Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797920463;
	b=YHEgt5QtV0EN5mx4elpq80UHy2TBmilBl4di8xpSP2U+I0lgyRDIe2KAvG2SWfX4pBGy
	 k1nwySXZx3adAaAc9POoav6K5QfSl4YwC2VfRIzd++NlG6fmFCdhyMs8g+uDSO7DMZIS/
	 9ahfj7G5r8bXsUX63dLACio9uRvHMCbCtSTOnUIo/jX+LLdl5RD8LIa7oR6h/p9GP6v73
	 ThGWopWmrQUh9qWqtvQSbXIW0CApO4Qsr/vLlXr/ECNBWfyaHE3Vlz3+alzNVE2Rwx6zu
	 7fh5D4ve9iNwADva6ew/ORPAIg6aFNOxvxmBt28Bl2L9JPL31llBbihkEuOTQeh8Fzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797920463;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=Fi30qU2PFp4wKTCU+EDWd10/vO9Vpqc6NLfSbSNRpHk=;
	b=yQ3+SWs/37+pAvjsfCViaFUet815wt8baYNwojadLqpXPz9MNzna/w+UGkbgMBfCcSps
	 uawq+AuCzIBhXKMiE/thPqW7KPrEufViRSFGnd19znWC+E9T1z1F/LK7u/l7R4lk2ZmJQ
	 8/0NCTHFjTO3EXIcvCPTH6vld/0jPpkJe449p/WKmgfgwa8KmH93C9qqeRSgi7b5Kaq+K
	 rtlUu96nG4CVpZ6BswIwTdmaNcBedoWBv2flNhp5ZtYFJeYkNf0xNd0U2tK2Lt1ui4osS
	 c/FbQ8oetTJRYM1Q5z3PIsGGSCX7NtlS9v2RxscQNf2BPYl1T/jRtCD4Jd9Ie3yXNSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="hqQQ31//";
	arc=none smtp.remote-ip=209.85.161.52
Received: from mail-oo1-f52.google.com (mail-oo1-f52.google.com [209.85.161.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E94AB606A338
	for <git@vger.kernel.org>; Tue, 22 Dec 2026 06:21:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E94AB606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hqQQ31//
Received: by mail-oo1-f52.google.com with SMTP id 006d021491bc7-7321702c4f9so294046eaf.1
        for <git@vger.kernel.org>; Mon, 21 Dec 2026 22:21:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797920460; x=1798525260; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Fi30qU2PFp4wKTCU+EDWd10/vO9Vpqc6NLfSbSNRpHk=;
        b=hqQQ31//KQP/1KyDA3X9X8PT95fbDZ0Qrh3qAKVYNXG5SoABTw9glXriYalvrW4N6s
         ohVM/XkLdYXTzX6oI0mc/zJSk4LeYTvQ5gdhfPEqqHpIxafixdajIw5qGsm7owb94CZm
         4MzX8BhhawglzjtSO5CgbCDawMaJF0SptHA5Xekvw+wsis4acii04Efw97gjwXprF6mz
         qO6BiePuJlSafPfcBJmhrOFcH4RvF54XeN936Mmbu/SSDb0Y7WEvan8vlxyBORa0mX5D
         Y6jQDGScC44/T/jETAEzyFLS6b+WgN8orCpZjhiy4yfqujBVECpQsyAYPdQrKHSDIYA5
         /4aA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797920460; x=1798525260;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Fi30qU2PFp4wKTCU+EDWd10/vO9Vpqc6NLfSbSNRpHk=;
        b=0COgOY76kQaUvCT+Srze8hRF+ed2kZ8s16FJo5fjAFC8aVY10xEubO4BRdsOk608sN
         BQwLefC6ZWLJcsMpLspyN9ooSHXWuxcPpfKvbHKOEOjfb1rgVSVBBsVWu9NAKSPJfzcl
         QjvTxZwfw0d+YI2VpL01Gz3kku4BgWzCwr0HAb5/yKCh4zXUvDCntfjEcw5MXv50rsXc
         81Yl3cu/jjBQtTETFi5hJhZ9kEtwzeWLaGNyOt1elHiTOCkUbbGdkU3x9wXQ9pvYK8st
         USJ7Yz5Nb6C/blRw+afR0CgSjrJ3bdKWWvDN8S+R4egpsm71xhL/Ua5HDZYwZFdFv7Zf
         EXDA==
X-Gm-Message-State: AB4q+uFLXD+WZfIL99Zl+t/ewsLd/DUYnsYYMv+4dFm8uPcKg4n7Dw/W
	eBC2XpvrwHyLlViGwf/PRmDR+zPyEz2Ktyq2vvKSd1tLinojShyIVDUmtOBcKjo0FrQhUQ==
X-Gm-Gg: AZFdTZeUtAQ2J63ay7Org48T16zKsE5I+S6DROqB9pmPAI0KvK0ra4sUKZ8yl/IOJK1
	n7+/m+nJ/H3ywHGQ3l2CaDWlqzhlfglogRH2BAOBr4ubIG2iHh4Whxb77UQ7J6aFayezU2lgE6H
	s4NFesrRIRJntsm/uFRhgIN1N46A847fT2piJF3RRhXzewXbjTTr6ehi8Z2LIYfzRfiFiGgyeoE
	/I6BuLSsqL7iKsk1csDlcPALjqe6vnkCcNMBrqgFseYXZxLsgYk79u1eCBIdkTgtaTC1EOP95B8
	q3/o9hBxn3jBGeU8V7kVusvhV+xOkumjvVwcGDCk6hv7MoeX+jqBaNqr6VaA3mB/TPaXL6GYLhX
	I2zahneRy9OEUrbivB8jEyoJIdK7IA/qPl6lv1Nl4V2/GhpZ/nHOGvt5ggP1WauhfQVoI9t3/ts
	HPd8hmXKFoRT4/g3hKXncrjmnU2cZ6Qw1lfg1AZ6r9u0tdgYT/hQomm9eUjjDCKEqSYx24Vavnp
	VC3833mpKv2nKuqhUXaNAzzvv9MKbssh5zHpog/30qASw0eNVFtMy2TexKMzguhtXfpuEEm+V+f
	52xKTB1velEcUOFlOYZ7ipGoWW9toll0hcfVAs60J1hzAd3Ca7Cyh5xShAu5VYmupbc2/C7KmWt
	IdAvJHE9bBjJFeL5CuYF5K28=
X-Received: by 2002:a05:6820:1621:b0:71e:298:ccb0 with SMTP id 006d021491bc7-7396a441532mr1589665eaf.14.1797920456286;
        Mon, 21 Dec 2026 22:20:56 -0800 (PST)
Received: from 1.0.0.127.in-addr.arpa ([183.23.199.67])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-5159a1fa9aasm5163053fac.12.2026.12.21.22.20.48
        (version=TLS1_2 cipher=ECDHE-ECDSA-CHACHA20-POLY1305 bits=256/256);
        Mon, 21 Dec 2026 22:20:53 -0800 (PST)
From: WENJIEQIU <wenjieq2013@gmail.com>
To: git@vger.kernel.org
Cc: Junio C Hamano <gitster@pobox.com>,
    Patrick Steinhardt <ps@pks.im>,
    Johannes Schindelin <johannes.schindelin@gmx.de>
Subject: [RFC PATCH] Git XFile: protecting and sharing untracked project files
Date: Tue, 22 Dec 2026 14:20:26 +0800
Message-ID: <xfile.2521.rfc.35d30a304c0b8aa3513ad86b59affb7ef5185101@gmail.com>
In-Reply-To: <pull.2521.git.git.1797165922.gitgitgadget@gmail.com>
References: <pull.2521.git.git.1797165922.gitgitgadget@gmail.com>
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Subject: xfile: separate device exchange from worktree protection

Keep worktree checks available without a device service. Consult the
local registry before staging, cleaning or replacing protected paths,
and recheck interactive clean selections after user input.

Run device commands in a separate engine. Require explicit discovery
for Git-hosted announcements and leave ordinary clone unchanged.
Bind grants to the selected devices and snapshots, recover interrupted
installs under the vault lock, and bound network retries.

Document the commands and exercise protection, authorization, recovery
and transfer behavior in the Git test suite.

Signed-off-by: WENJIEQIU <wenjieq2013@gmail.com>
---
This RFC is the fourth commit of Git XFile in PR #2521. It applies on
top of db6d886820, patch 3/3 in the original series. I am sending only
the change that follows those three patches.

https://github.com/git/git/pull/2521
https://github.com/git/git/actions/runs/50940730670
https://github.com/jeq430/git/commit/35d30a304c0b8aa3513ad86b59affb7ef5185101

Git-XFile

Not every project file needs version control. Whenever people need to
work together on a file, they should have a simple, consistent way to
do it. Git makes version control a habit. Git-XFile extends that habit
to sharing files across the project.

Let versioning and collaboration each have their place, and bring both
together in one workflow.

Why Git-XFile

On one computer, I designed a 3D mechanical model and exported it as a
STEP file. Later I needed the model for another task on a different
computer. I kept it alongside the rest of the project in my working
tree, so I ran git add, git commit and git push origin main. The push
failed. At about 500 MB, the STEP file exceeded the server's file size
limit.

I could see why the server imposed that limit. I just needed one copy
of the export on the other machine. I had no reason to preserve every
intermediate export in the project's history or even to store it
temporarily on a server.

I could have used a USB drive, cloud storage, WeChat's File Transfer
Assistant or AirDrop. What bothered me was having to interrupt my work
to choose another tool, get the file to the right place, then remember
which files needed special handling the next time I cleaned up the
project. I missed the feeling that once I had told Git what I wanted,
it was taken care of.

The same problem comes up in a team. A few people may need an
intermediate file for one part of a project. Some files contain
sensitive information that should only reach particular recipients
over an encrypted connection. I wanted to handle those cases from the
directory where I already work and get back to the problem at hand.

What Git-XFile does

Git-XFile supports on-demand, peer-to-peer sharing of selected untracked
files and directories between local worktrees. The publisher chooses a
snapshot and a recipient. The recipient retrieves it with git xfile
clone. The normal Git object format and history model are unchanged.

Git tracks revisions in its object database and lets collaborators
synchronize and merge them. XFile stores snapshots locally and lets
selected devices exchange them. With direct transfer, the file content
never needs to enter Git history or occupy space on the Git host.

One project, one repository, one workflow. Devices connect as needed,
and encrypted transfers limit exposure to the selected recipients.
Keeping the commands in the same place lets me concentrate on the
work, even when a file is too large for the Git host.

One workflow architecture

Why involve Git at all? I can ignore model.step and still accidentally
stage it with git add -f or remove it with git clean -fdx. A separate
file transfer tool cannot veto those decisions when Git selects paths.

This change separates the worktree checks from device exchange. Git
reads worktree-local rules before staging, cleaning or overwriting
paths. The checks work without the device engine. Ordinary git clone
is unchanged from the base of the series.

The git xfile command invokes an optional xfile-engine process. The
engine registers paths, manages identities and snapshots, and provides
authorized streams to the transport layer. The engine source is still
in this tree. I would welcome feedback on two questions.

  1. Would explicit protection for selected untracked paths be useful
     on its own? When should a user be able to override it?
  2. Should the exchange engine be distributed separately from Git?

Independent modules under xfile/

  core/       Device discovery, pairing and transfer sessions. Check
              the project binding before granting access.
  protect/    Register paths and check staging, deletion and overwrite
              operations. Git only reads the rules for this worktree.
  vault/      Encrypted snapshots, installation and recovery. Recovery
              and garbage collection take the same exclusive lock.
  identity/   Device keys, pairing profiles and recipient identities.
              Stop if the existing identity cannot be unlocked.
  transport/  Connections, chunks, rate limits and retries. Access
              snapshots only through authorized streams.
  crypto/     Authenticate peers and encrypt and decrypt data. Release
              no plaintext on authentication failure.
  cli/        Parse commands and dispatch requests. Reject incompatible
              API versions and oversized requests.
  tests/      Module dependencies, pairing and transfers with isolated
              identities and worktrees.

Technical details

  * Compare path components with Unicode 15.1 canonical equivalence
    and case folding. Check protected paths before writing objects,
    including with add -f and alternate indexes.
  * Abort the entire clean operation if a selected path is protected.
    Recheck after interactive confirmation. Check checkout, restore
    and reset --hard for overwrites of protected paths.
  * Use built-in ChaCha20-Poly1305 by default, with optional OpenSSL
    EVP support (3.0 or later). Keep encrypted state separate from
    the unlock file. Restoring the identity requires both.
  * Read XVM1 through XVM3 registration records and write XVM2 or XVM3.
    Reject symlinks during capture. Preserve grants on normal refresh.
    Replace each entry atomically and recover interrupted installs
    from the transaction journal.
  * Fix the sharing scope before pairing. Both users compare full
    fingerprints during interactive pairing. Check the recipient and
    snapshot version. Grants may expire or be revoked.
  * Verify received data before resuming and the full snapshot upon
    completion. Report progress and the receiving device's result for
    each path to the publisher.
  * XFile Relay bridges outbound connections from both peers. TURN
    supports outbound TCP connections to paired devices only.
  * Optional Git announcements use refs/xfile/v6/ for encrypted control
    records. The coordinator checks admission credentials. The transfer
    endpoints separately check file permissions.
  * The engine supports cancellation. Timeouts are available for clone
    and list --available.
  * Tests use separate home directories and worktrees for each device
    and loopback connections for network tests.
  * Make and Meson can build the optional engine. CMake builds only the
    Git side.

Getting started

Both users install a build with the XFile engine and open worktrees of
the same project. On A's computer, register the untracked model and
leave the link running.

    git xfile add -- model.step
    git xfile link --file=model.step

On B's computer, select A's invitation after running

    git xfile clone

Both users compare the full fingerprints and confirm pairing. B then
receives the snapshot.

Commands

    git xfile add -- model.step
        Register or refresh a snapshot. Use --dry-run to preview or
        --local-only to clear grants. A normal refresh preserves scope.
    git xfile config
        Query STUN and TURN without creating an identity or contacting
        the network. Set a service address globally or use off.
    git xfile id
        Print the current account's full device public key ID.
    git xfile del -- model.step
        Withdraw a publication or drop a subscription. Keep the file
        and its protection rules.
    git xfile clean
        Withdraw publications and subscriptions in this worktree and
        keep the working files. git clean can delete untracked files.
    git xfile link --file=model.step --to=beta
        Share a snapshot with a paired device. Omit --to for the first
        direct connection and confirm in the terminal.
    git xfile clone --host=alpha --file=model.step
        Retrieve the file in the current worktree. With --sealed-only,
        receive only encrypted content.
    git xfile list --available --json
        List local entries by default. Use --available to query peers
        and --json for machine-readable output.
    git xfile invite --dir=xfdoc
        Invite one device for five minutes. Confirmation grants
        persistent directory access, unlike a one-time link.

AI-generated user research

A large language model generated these illustrative scenarios and fit
estimates out of 100. They are not measurements of adoption.

  94  Mechanical design and CAD/CAE. A designer sends a 500 MB trial
      STEP model to a simulation engineer to check assembly clearances.
  93  Independent developers. Replay a desktop recording on a laptop
      to compare the time required for the same operations.
  92  Embedded systems. Share 20 ms of bus traces before a reset with
      a firmware engineer investigating a failed boot.
  90  Machine learning. Compare two interim training checkpoints on
      the same inference device for false positives.
  90  Games. A technical artist shares test lightmaps with a level
      designer to locate light leaks.
  89  PCB and EDA. Check an early board export for interference
      between connectors and the enclosure.
  89  Small teams. Give frontend developers and testers the same
      mock orders for a demonstration.
  87  Robotics and controls. Replay a sensor trace around a false
      emergency stop with an algorithm engineer.
  85  QA and performance. Share a browser trace to diagnose a slow
      rendering step during a page stutter.
  84  Film and audio. Compare two low-bitrate previews of a shot
      with a director to settle the timing of a transition.
  82  Research and HPC. Inspect a flow field from an anomalous time
      step on a colleague's workstation for numerical divergence.
  80  Client applications. Reproduce a crash on a specific device
      with an instrumented development build.
  78  Operations and SRE. Share two minutes of redacted incident
      logs with the service owner to investigate a timeout.
  77  Data analysis and BI. Reconcile differing report totals with
      finance using a few de-identified records.
  72  Frontend design. Compare three transition previews with a
      frontend engineer on a physical device.
  71  Contractors. Get approval for a material from a partial test
      render before rendering the entire scene.
  68  ETL and databases. Reproduce a date parsing failure from a few
      redacted rows rejected by an import job.
  68  Incident response. Give an authorized analyst a sanitized
      traffic capture to check for a false alarm.
  66  Cloud IDEs. Reproduce an out-of-memory failure in a constrained
      workspace with the original temporary input bundle.
  64  Git tools and plugins. Send a profile to a maintainer to locate
      an expensive call during an indexing stall.
  63  Backend and SDKs. Reproduce a deserialization error using one
      redacted response shared with an SDK maintainer.
  62  Documentation and localization. Share a screenshot of a
      truncated German label to fix the button width.
  62  Windows teams. Send redacted installer logs from one PC to
      the packaging engineer to diagnose a dependency conflict.
  61  Education. Share intermediate lab results with a classmate
      for trial plots on a personal computer.
  61  Regulated teams. Validate an import with temporary synthetic
      patient records in an approved environment.
  61  CI/CD. Inspect one build's linker map with a developer after
      an unexpected increase in firmware size.
  57  Open source contributors. Share a large generated parser input
      with the maintainer to reduce a crash reproducer.
  51  Git maintainers and distributors. Share a trace of an unusually
      slow git repack to locate a bottleneck.
  48  Desktop IT and compliance. Review redacted diagnostics from
      a pilot machine to verify one policy deployment.

Source tree

The following paths cover all four commits. Counts show added and
removed lines for pre-existing files relative to the series base.
The diff following this overview contains only the fourth commit.

git/
├── .gitignore                                        +5/-0
├── GIT-BUILD-OPTIONS.in                              +1/-0
├── Makefile                                          +86/-4
├── builtin.h                                         +2/-0
├── command-list.txt                                  +2/-0
├── dir.c                                             +6/-0
├── entry.c                                           +5/-0
├── fsck.c                                            +2/-2
├── git.c                                             +2/-0
├── meson.build                                       +81/-0
├── meson_options.txt                                 +5/-0
├── read-cache.c                                      +4/-0
├── repository.c                                      +10/-1
├── repository.h                                      +3/-0
├── tree-diff.c                                       +2/-2
├── tree-walk.c                                       +23/-19
├── tree-walk.h                                       +2/-2
├── tree.c                                            +1/-1
├── unpack-trees.c                                    +9/-0
├── Documentation/
│   ├── config.adoc                                   +2/-0
│   ├── git-xfile--service.adoc
│   ├── git-xfile.adoc
│   ├── gitdatamodel.adoc                             +6/-1
│   ├── meson.build                                   +2/-0
│   └── config/
│       └── xfile.adoc
├── builtin/
│   ├── checkout.c                                    +10/-0
│   ├── clean.c                                       +21/-5
│   ├── grep.c                                        +9/-9
│   ├── update-index.c                                +4/-0
│   └── xfile.c
├── contrib/
│   ├── buildsystems/
│   │   └── CMakeLists.txt                            +1/-0
│   └── xfile/
│       └── unicode/
│           ├── LICENSE.txt
│           ├── README.md
│           └── generate.py
├── t/
│   ├── meson.build                                   +4/-0
│   ├── t1092-sparse-checkout-compatibility.sh        +5/-0
│   ├── t7529-xfile.sh
│   ├── t7530-xfile-peer.sh
│   ├── t7531-xfile-protect.sh
│   └── t7532-xfile-modules.sh
└── xfile/
    ├── README.md
    ├── cli/
    │   ├── api.h
    │   ├── engine.c
    │   ├── options.c
    │   └── options.h
    ├── core/
    │   ├── core-internal.h
    │   ├── core.c
    │   ├── core.h
    │   ├── discovery.c
    │   ├── discovery.h
    │   ├── item.h
    │   ├── pairing.c
    │   ├── pairing.h
    │   ├── posix-dir.h
    │   ├── session.c
    │   ├── session.h
    │   ├── xflink-config.c
    │   ├── xflink-config.h
    │   ├── xflink-service.c
    │   └── xflink-service.h
    ├── crypto/
    │   ├── noise.h
    │   ├── xfcrypto.c
    │   ├── xfcrypto.h
    │   ├── xfnoise.c
    │   ├── xfopenssl.c
    │   └── xfportable.c
    ├── identity/
    │   ├── device-key.h
    │   ├── identity.c
    │   ├── identity.h
    │   ├── profile.h
    │   ├── xfpair-store.h
    │   └── xfprofile.c
    ├── protect/
    │   ├── path.c
    │   ├── protect.c
    │   ├── protect.h
    │   ├── registry.c
    │   ├── registry.h
    │   ├── rules-internal.h
    │   ├── validate.h
    │   ├── xfunicode-data.inc
    │   ├── xfunicode.c
    │   └── xfunicode.h
    ├── tests/
    │   ├── cancel.py
    │   ├── check-modules.perl
    │   ├── clean-prompt.perl
    │   ├── core.c
    │   ├── lib-peer.sh
    │   ├── pair.py
    │   ├── stream.c
    │   └── turn.py
    ├── transport/
    │   ├── xfbulletin.c
    │   ├── xfbulletin.h
    │   ├── xfgrant.c
    │   ├── xfgrant.h
    │   ├── xfhub.c
    │   ├── xfhub.h
    │   ├── xfinvite.c
    │   ├── xfinvite.h
    │   ├── xflan.c
    │   ├── xflan.h
    │   ├── xflink-transport.c
    │   ├── xflink-transport.h
    │   ├── xfpeer.c
    │   ├── xfpeer.h
    │   ├── xfpeer_int.h
    │   ├── xfrange.c
    │   ├── xfrange.h
    │   ├── xfrate.c
    │   ├── xfrate.h
    │   ├── xfrelay.c
    │   ├── xfrelay.h
    │   ├── xfrgit.c
    │   ├── xfrgit.h
    │   ├── xfrnet.c
    │   ├── xfrnet.h
    │   ├── xfrpublish.c
    │   ├── xfrpublish.h
    │   ├── xfturn.c
    │   └── xfturn.h
    └── vault/
        ├── apply.c
        ├── gc.c
        ├── parts.c
        ├── parts.h
        ├── recovery.c
        ├── snapshot.c
        ├── stream.c
        ├── stream.h
        ├── transaction-internal.h
        ├── transfer.h
        ├── vault-internal.h
        ├── xfaudit.c
        ├── xfaudit.h
        ├── xfvault.c
        └── xfvault.h

Thanks,
WENJIEQIU

 .gitignore                               |    3 +
 Documentation/config.adoc                |    2 +
 Documentation/config/xfile.adoc          |   26 +
 Documentation/git-xfile--service.adoc    |   53 +-
 Documentation/git-xfile.adoc             |  225 ++-
 GIT-BUILD-OPTIONS.in                     |    1 +
 Makefile                                 |  115 +-
 builtin/checkout.c                       |   10 +
 builtin/clean.c                          |   25 +-
 builtin/clone.c                          |  113 --
 builtin/update-index.c                   |    2 +-
 builtin/xfile.c                          | 1390 +---------------
 contrib/buildsystems/CMakeLists.txt      |    1 +
 contrib/xfile/unicode/README.md          |    8 +-
 dir.c                                    |    6 +
 entry.c                                  |    2 +-
 git.c                                    |    4 +-
 meson.build                              |  106 +-
 meson_options.txt                        |    5 +
 read-cache.c                             |    2 +-
 repository.c                             |   11 +-
 repository.h                             |    3 +
 t/meson.build                            |    3 +
 t/t1092-sparse-checkout-compatibility.sh |    5 +
 t/t7529-xfile.sh                         |  252 ++-
 t/t7530-xfile-peer.sh                    |  227 +++
 t/t7531-xfile-protect.sh                 |   79 +
 t/t7532-xfile-modules.sh                 |  202 +++
 unpack-trees.c                           |    2 +-
 xfile/README.md                          |   92 ++
 xfile/cli/api.h                          |   14 +
 xfile/cli/engine.c                       |  664 ++++++++
 xfile/cli/options.c                      |  178 ++
 xfile/cli/options.h                      |   21 +
 xfile/core/core-internal.h               |   19 +
 xfile/core/core.c                        |  341 ++++
 xfile/core/core.h                        |   68 +
 xfile/core/discovery.c                   |  229 +++
 xfile/core/discovery.h                   |   33 +
 xfile/core/item.h                        |   44 +
 xfile/core/pairing.c                     |  139 ++
 xfile/core/pairing.h                     |   34 +
 xfile/{ => core}/posix-dir.h             |    0
 xfile/core/session.c                     |  202 +++
 xfile/core/session.h                     |   27 +
 xfile/{ => core}/xflink-config.c         |  100 +-
 xfile/{ => core}/xflink-config.h         |    5 +-
 xfile/{ => core}/xflink-service.c        |   60 +-
 xfile/{ => core}/xflink-service.h        |    3 +-
 xfile/crypto/noise.h                     |   31 +
 xfile/{ => crypto}/xfcrypto.c            |  216 +--
 xfile/{ => crypto}/xfcrypto.h            |    0
 xfile/{ => crypto}/xfnoise.c             |   60 +-
 xfile/crypto/xfopenssl.c                 |   63 +
 xfile/crypto/xfportable.c                |  221 +++
 xfile/identity/device-key.h              |   26 +
 xfile/identity/identity.c                |  271 ++++
 xfile/identity/identity.h                |   49 +
 xfile/identity/profile.h                 |   40 +
 xfile/{ => identity}/xfpair-store.h      |    2 +-
 xfile/{ => identity}/xfprofile.c         |  360 ++---
 xfile/protect/path.c                     |   76 +
 xfile/protect/protect.c                  |  106 ++
 xfile/protect/protect.h                  |   15 +
 xfile/{protect.c => protect/registry.c}  |  109 +-
 xfile/{protect.h => protect/registry.h}  |    8 +-
 xfile/protect/rules-internal.h           |   13 +
 xfile/protect/validate.h                 |    9 +
 xfile/{ => protect}/xfunicode-data.inc   |    0
 xfile/{ => protect}/xfunicode.c          |    4 +-
 xfile/{ => protect}/xfunicode.h          |    0
 xfile/tests/cancel.py                    |   64 +
 xfile/tests/check-modules.perl           |   56 +
 xfile/tests/clean-prompt.perl            |   19 +
 xfile/tests/core.c                       |   77 +
 xfile/tests/lib-peer.sh                  |   67 +
 xfile/tests/pair.py                      |  111 ++
 xfile/tests/stream.c                     |  149 ++
 xfile/tests/turn.py                      |  216 +++
 xfile/{ => transport}/xfbulletin.c       |   34 +-
 xfile/{ => transport}/xfbulletin.h       |    6 +-
 xfile/{ => transport}/xfgrant.c          |   34 +-
 xfile/{ => transport}/xfgrant.h          |   15 +-
 xfile/{ => transport}/xfhub.c            |   23 +-
 xfile/{ => transport}/xfhub.h            |    5 +-
 xfile/{ => transport}/xfinvite.c         |  104 +-
 xfile/{ => transport}/xfinvite.h         |    2 +-
 xfile/{ => transport}/xflan.c            |   16 +-
 xfile/{ => transport}/xflan.h            |    5 +-
 xfile/{ => transport}/xflink-transport.c |   23 +-
 xfile/{ => transport}/xflink-transport.h |    7 +-
 xfile/{ => transport}/xfpeer.c           |  734 +++++----
 xfile/transport/xfpeer.h                 |   16 +
 xfile/transport/xfpeer_int.h             |   15 +
 xfile/{ => transport}/xfrange.c          |  144 +-
 xfile/transport/xfrange.h                |   33 +
 xfile/{ => transport}/xfrate.c           |    4 +-
 xfile/{ => transport}/xfrate.h           |    0
 xfile/{ => transport}/xfrelay.c          |   78 +-
 xfile/{ => transport}/xfrelay.h          |    0
 xfile/{ => transport}/xfrgit.c           |  130 +-
 xfile/{ => transport}/xfrgit.h           |    1 +
 xfile/{ => transport}/xfrnet.c           |   16 +-
 xfile/{ => transport}/xfrnet.h           |   17 +-
 xfile/{ => transport}/xfrpublish.c       |   46 +-
 xfile/{ => transport}/xfrpublish.h       |    4 +-
 xfile/transport/xfturn.c                 |  380 +++++
 xfile/transport/xfturn.h                 |   14 +
 xfile/vault/apply.c                      |  406 +++++
 xfile/vault/gc.c                         |  118 ++
 xfile/vault/parts.c                      |  140 ++
 xfile/vault/parts.h                      |   13 +
 xfile/vault/recovery.c                   |  161 ++
 xfile/vault/snapshot.c                   |  677 ++++++++
 xfile/vault/stream.c                     |  180 +++
 xfile/vault/stream.h                     |   59 +
 xfile/vault/transaction-internal.h       |   62 +
 xfile/vault/transfer.h                   |   53 +
 xfile/vault/vault-internal.h             |   12 +
 xfile/{ => vault}/xfaudit.c              |    8 +-
 xfile/{ => vault}/xfaudit.h              |    2 +-
 xfile/vault/xfvault.c                    | 1212 ++++++++++++++
 xfile/vault/xfvault.h                    |   56 +
 xfile/xfkeychain.c                       |  116 --
 xfile/xfkeychain.h                       |   19 -
 xfile/xfpeer.h                           |   28 -
 xfile/xfpeer_int.h                       |   51 -
 xfile/xfrange.h                          |   26 -
 xfile/xfvault.c                          | 2596 ------------------------------
 xfile/xfvault.h                          |  102 --
 130 files changed, 9985 insertions(+), 5612 deletions(-)

diff --git a/.gitignore b/.gitignore
index 20772000d117b1a33f416e73fda2207677c5172b..40c0bbfeffee6ccd0209a02bb8b21fb0b0952a4b 100644
--- a/.gitignore
+++ b/.gitignore
@@ -195,6 +195,9 @@
 /git-write-tree
 /git-xfile
 /git-xfile--service
+/xfile-engine
+/test-xfile-core
+/test-xfile-stream
 /scalar
 /git-core-*/?*
 /git.res
diff --git a/Documentation/config.adoc b/Documentation/config.adoc
index aa6360e230af2b830f6b1880438e135aa62d0b9c..b0b8914209f6d28be028eaab121767458e20ac46 100644
--- a/Documentation/config.adoc
+++ b/Documentation/config.adoc
@@ -633,3 +633,5 @@ include::config/versionsort.adoc[]
 include::config/web.adoc[]
 
 include::config/worktree.adoc[]
+
+include::config/xfile.adoc[]
diff --git a/Documentation/config/xfile.adoc b/Documentation/config/xfile.adoc
new file mode 100644
index 0000000000000000000000000000000000000000..5d22424242a23b18e655e8377a5d27ce5206c11d
--- /dev/null
+++ b/Documentation/config/xfile.adoc
@@ -0,0 +1,26 @@
+xfile.linkBackend::
+	Select `direct` (the default), `git` or `coordinator` in protected
+	configuration. A direct link pairs one device interactively or
+	serves one item to a named, previously paired device.
+	The Git backend uses the origin for encrypted control records under
+	`refs/xfile/v6/`. The coordinator backend requires enrollment.
+	Neither backend stores working file contents on the Git server.
+	Repository-local configuration cannot enable either service.
+
+xfile.allowedDevice::
+	Public device ID (64 hexadecimal digits) authorized to request a
+	direct or Git-origin publication. Repeat for multiple devices. Only protected
+	configuration is honored. Git-origin directory links require at least one ID.
+	A single-file recipient selected by `--to` must be on this list if
+	it is configured. Verify IDs independently before granting access.
+
+xfile.turn::
+	Optional TURN TCP server (`host:port`) for outbound transfers to a
+	paired IPv4 TCP peer. The default is `off`. This requires separate
+	TURN credentials and does not select the XFile relay protocol.
+	Only protected configuration is honored. See linkgit:git-xfile[1].
+
+xfile.stun::
+	Optional STUN server (`host:port`) for Git-origin address discovery.
+	The default is `off`. Enabling it discloses the public network address
+	to the selected observer. Only protected configuration is honored.
diff --git a/Documentation/git-xfile--service.adoc b/Documentation/git-xfile--service.adoc
index c721fa1c15a4d4afe4554d40c91e7efdbe3f9156..dd3b541b9d69f280e86c870c50c14f2c27678930 100644
--- a/Documentation/git-xfile--service.adoc
+++ b/Documentation/git-xfile--service.adoc
@@ -13,7 +13,6 @@ git xfile--service hub init --origin=<url> --endpoint=tcp:<host>:<port> --bundle
 git xfile--service hub enroll --bundle=<file>
 git xfile--service hub run --listen=tcp:<address>:<port>
 git xfile--service identity show
-git xfile--service keychain import
 git xfile--service audit [--json]
 git xfile--service config check --file <profile>
 git xfile--service config import --file <profile>
@@ -45,6 +44,25 @@ lines containing alias, 64-digit public key and endpoint. Both sides must
 agree on workspace. Endpoints include tcp:HOST:PORT, tcp:[IPV6]:PORT,
 and unix:/absolute/path. A listener is enabled only by explicit command.
 
+For example, create this file outside the checkout with mode 0600,
+substituting a shared random workspace ID, the actual absolute path
+and the verified public ID from `git xfile id` on the other device:
+
+------------
+workspace <32-hex-digit-workspace>
+name alpha
+root /absolute/path/to/project
+listen tcp:127.0.0.1:47370
+peer beta <64-hex-digit-id> tcp:127.0.0.1:47371
+------------
+
+For a loopback test, use a second account and swap the names, public
+IDs, checkout paths and ports on the other side. For two computers
+use reachable interface addresses. Check and import each local profile
+with `git xfile--service config check --file <profile>` and
+`git xfile--service config import --file <profile>`. An imported peer
+still needs an item grant.
+
 SERVING AND RECOVERY
 --------------------
 The relay command takes a TCP listening endpoint. All three participants
@@ -71,22 +89,23 @@ directories exist, set `XFILE_HOME` to the known original directory.
 If access to an existing identity is lost, restore its directory and
 unlock material before retrying.
 
-Linux creates `$HOME/.xfile-device-unlock` with 32 random bytes
-and mode 0600. A fresh macOS installation uses the user Keychain.
-An existing Keychain enrollment is reused. A dev.2 file-backed device
-using the default file path can keep that file on macOS as well.
-
-To keep a custom dev.2 installation, supply its original `XFILE_HOME`
-and, for file-backed use, its original `XFILE_UNLOCK_FILE`. Both paths
-must be absolute, private and outside the worktree. Keep the unlock
-file separate from the state directory and vault. `XFILE_UNLOCK_BACKEND`
-can explicitly select `file` or, on supported macOS builds, `keychain`.
-Use `keychain import` with the original file to enroll an existing
-file-backed identity in the Keychain. A locked or unavailable enrolled
-Keychain, an invalid file, or missing original unlock material for an
-existing identity requires recovery. Restore access to the original key
-and retry. Keep a protected backup of both the unlock material and the
-encrypted state.
+XFile creates `$HOME/.xfile-device-unlock` with 32 random bytes and mode
+0600 on first use. The regular file must belong to the current user
+and have only one link. Keep the unlock file outside the worktree,
+device state and vault. Back up the encrypted state and unlock file
+separately. Anyone who has both can use the identity.
+
+For a custom installation, keep the original absolute paths specified by
+`XFILE_HOME` and `XFILE_UNLOCK_FILE`. XFile never creates a caller-specified
+unlock file. The legacy `XFILE_UNLOCK_BACKEND=file` setting is redundant.
+Other backend selections are rejected.
+
+Older macOS installations may have stored the unlock material only in
+Keychain. This version neither accesses Keychain nor imports keys into it.
+Before upgrading, verify that you have the matching original 32-byte
+unlock file. If it is unavailable, retain the old installation and state.
+A public device ID or a keychain-id file cannot recover the secret.
+Never substitute a new file for a lost key.
 
 The audit subcommand reads up to 256 encrypted local lifecycle events.
 The JSON output contains the local path, version, sequence, operation and
diff --git a/Documentation/git-xfile.adoc b/Documentation/git-xfile.adoc
index ed18c29cdfd22fe2897142d7ab8197140c0b2ea8..70ab65a60cdc4f9b229c91e15760c3bafb2f19b7 100644
--- a/Documentation/git-xfile.adoc
+++ b/Documentation/git-xfile.adoc
@@ -9,44 +9,80 @@ SYNOPSIS
 --------
 [synopsis]
 git xfile add [--dry-run] [--to=<device>...] [--serve-via=<device>...] [--local-only] [--ttl=<duration>] -- <path>
+git xfile config [(stun | turn) [<host>:<port> | off]]
 git xfile id
 git xfile del -- <path>
 git xfile clean
+git xfile link (--dir=<path> | --file=<path>) [--to=<paired-device>]
 git xfile link [--dir=<path> | --all | --auto] [--name=<alias>] [--foreground] | --stop
 git xfile link --file=<path> --to=<device-id-or-paired-alias> [--name=<alias>] [--foreground]
-git xfile clone [--host=<name-or-address>] [--dir=<path> | --all] [--sealed-only]
-git xfile list [--available] [--json]
+git xfile clone [--timeout=<seconds>] [--host=<name-or-address>] [--dir=<path> | --all] [--sealed-only]
+git xfile list [--available [--timeout=<seconds>]] [--json]
 git xfile invite (--dir=<path> | --all) [--name=<alias>] [--interface=<IPv4-or-none>] [--port=<port>] [--data-port=<port>] [--code]
-git xfile clone [--interactive] [--connect=tcp:<IPv4>:<port>] [--name=<alias>] [--interface=<IPv4-or-none>] [--code]
-git xfile clone [--host=<name-or-address>] [--dir=<name> | --file=<path>] [--sealed-only]
+git xfile clone [--timeout=<seconds>] [--interactive] [--connect=tcp:<IPv4>:<port>] [--name=<alias>] [--interface=<IPv4-or-none>] [--code]
+git xfile clone [--timeout=<seconds>] [--host=<name-or-address>] [--dir=<name> | --file=<path>] [--sealed-only]
 
 DESCRIPTION
 -----------
-XFile moves registered working files between devices. The Git origin carries
-encrypted announcements and grants. Data travels between authenticated peers.
-The local ignore rules protect registered paths in this XFile-enabled Git.
+XFile exchanges untracked files and directories between authenticated
+devices. By default the devices connect using their local pairing profiles.
+No Git hosting service is needed for the exchange. Git checks a local
+protection record in addition to the worktree's ignore rules. Other Git
+installations may ignore both XFile records.
 
 FIRST USE
 ---------
-Install the XFile-enabled Git on each device and use working trees with the same
-origin URL. Both devices need their usual Git credentials with permission to
-write the project's XFile refs. On the source, choose an untracked directory:
+Install Git with the XFile engine on both devices. In two checkouts with
+the same origin URL on a reachable local network, no XFile configuration,
+profile import or write access to the Git remote is needed. Register an
+untracked directory and leave the link running in a terminal:
 
 ------------
 git xfile add xfdoc
 git xfile link
 ------------
 
-On the receiving device, run this in its checkout, then choose a source and item:
+For a single file, use this pair of commands instead:
+
+------------
+git xfile add -- model.step
+git xfile link --file=model.step
+------------
+
+Check the displayed paths. On the receiving device, run:
 
 ------------
 git xfile clone
-git xfile list --json
 ------------
 
-Registration creates a local snapshot. The first plain Git-origin link publishes
-all eligible ordinary directories without prompting. Keep the publisher online.
-The receiving entry becomes `ready` after the verified files are materialized.
+Choose the invitation. Compare the entire fingerprint on both terminals
+using a trusted channel. Only if they match, type `yes` on both devices.
+Select the item number and confirm the size. Pairing saves the device
+profiles locally. The link grants access only for this session. Stop it
+with Ctrl-C. If multicast is unavailable, see `invite` for `--connect`.
+
+For subsequent transfers you can name a paired device explicitly. For
+example, on `alpha` run `git xfile link --file=model.step --to=beta`. On
+`beta`, run `git xfile list --available` and then
+`git xfile clone --host=alpha --file=model.step`.
+
+During a direct TCP `link`, the publisher shows the paired device and
+the path of each item the receiver selects. Progress counts verified
+snapshot blocks across all connections, including resumed blocks.
+`100%` means the blocks have arrived. Only `Confirmed: ready in worktree`
+means the receiver has verified and installed the snapshot. The final
+line also distinguishes cached items, encrypted-only storage and
+worktree conflicts. A lost status connection leaves the result
+unconfirmed. Sharing stays active until interrupted.
+
+Reports use a separate authenticated connection and require support on
+both devices and a threaded publisher. Older peers and relayed sessions
+can still transfer files without reports.
+
+The receiving entry becomes `ready` after verification and materialization.
+Use `--sealed-only` to receive it without writing a working file.
+Withdrawing a grant cannot recall
+data already delivered to the recipient.
 
 On first use, even for a local listing, XFile prepares a private device
 identity for the current OS account. A new account sees `[]` for the first
@@ -55,23 +91,74 @@ listing. On Linux and macOS the usual state directory is
 root-owned with mode 0755 and there is no XFile state there, a new
 device uses `$HOME/.git-xfile-state` automatically. Both locations use
 mode 0700. The chosen directory continues to hold this device's
-identity on subsequent runs. On Linux XFile creates a separate
-32-byte unlock file at
-`$HOME/.xfile-device-unlock` (mode 0600). On a fresh macOS account it
-uses the user's Keychain. An existing dev.2 installation using the
-standard file or Keychain can keep its identity. Continue to supply
-the original overrides for a custom installation.
+identity on subsequent runs. On both Linux and macOS, XFile creates a separate 32-byte unlock file
+at `$HOME/.xfile-device-unlock` (mode 0600). It does not access a system
+keychain. Keep the unlock file and encrypted state private and back them
+up separately. See linkgit:git-xfile--service[1] before upgrading a device
+that used a different unlock method.
 
 Installation and packaging do not enroll the installer or bake secrets
 into an image. No shell setup is required. To read the public key, run
-`git xfile id`. A fresh device can use the Git-origin workflow above.
+`git xfile id`. Verify public IDs on an independent channel.
 For an explicit local pairing, open an invitation in the publishing
 checkout. The interactive exchange creates both private profiles and grants
 the selected peer access to the listed directories. Manually imported
 profiles also work.
 
+NETWORK SETTINGS
+----------------
+Direct pairing needs no configuration. To inspect both optional servers,
+run `git xfile config`. To set a server, supply a host and a decimal port
+from 1 to 65535. Enclose IPv6 literals in brackets. For example:
+
+------------
+git xfile config stun stun.example.org:3478
+git xfile config turn turn.example.org:3478
+git xfile config turn off
+git xfile config stun off
+------------
+
+STUN observes an address for Git-origin discovery. TURN is an independent
+outbound route for a paired peer with a numeric IPv4 TCP endpoint. It
+does not relay pairing, provide inbound allocations, or select the Git
+backend. The TURN server must be able to reach the peer. Only TCP
+allocations (RFC 6062) with SHA-256 long-term credentials (RFC 8489) are
+supported. The relay sees endpoint addresses and traffic volume. Device
+authentication and file authorization remain mandatory. A failed TURN
+connection does not retry that TCP endpoint directly.
+
+A stale TURN nonce allows one new transaction within the same deadline.
+If a TURN data stream closes during a range download, XFile can reconnect
+once, authenticate the peer again and verify completed blocks before
+resuming the same revision. Authentication failures, access denials and
+expired deadlines do not trigger this retry. After a second disconnect,
+check the network and local files before repeating the command.
+
+For TURN only, place a private regular file called `turn` in this
+account's XFile state directory, outside the worktree. Use mode 0600
+and a single link. Supply four LF-terminated lines, in order: the exact
+configured server including port, realm, username, and password. Use
+1 to 127 printable non-space ASCII characters for each credential field
+and no colon in the username. Use a strong, dedicated random password.
+Keep this file out of Git and do not include credentials in the address.
+
+Use `--timeout=<seconds>` (1 to 65535) on `clone` or `list --available`
+to bound the entire foreground request including user input. Expiry
+terminates the request with SIGTERM. Ctrl-C cancels it. By default
+only protocol operations have deadlines. An ordinary peer handshake
+and each ordinary frame have separate 15-second budgets. After sending a
+complete range block the publisher allows up to 60 seconds for the next
+command, including time for a relay to drain queued data. Partial reads
+do not restart these budgets. Check local changes before retrying an
+interrupted transfer. An already installed file is not rolled back.
+
 COMMANDS
 --------
+config::
+	Show both effective servers, or name `stun` or `turn` to show one.
+	Supply a value to update the global Git configuration. Only protected
+	settings apply. Reading settings neither creates an identity nor
+	contacts a server.
 add::
 	Register a regular file or directory. A newly registered ordinary directory
 	is eligible for a subsequent bare Git-origin link. Standalone files and
@@ -79,7 +166,15 @@ add::
 	scope. Repeating add refreshes a snapshot and preserves its scope.
 	One or more
 	`--to` options replace the entire recipient list. Use `--local-only`
-	to remove all grants. A duration is a positive integer followed by
+	to remove all grants. It cannot be combined with `--to` or `--serve-via`.
+	To grant access again, run `git xfile add --to=beta -- model.step`
+	with the paired recipient and the registered path. A plain refresh
+	keeps the entry private.
+	Each `--serve-via` names a recipient permitted to serve a cached
+	snapshot to another authorized recipient. The delegate must also
+	be in the recipient list. The owner must be reachable to authorize
+	the transfer. Revoking a grant cannot erase a copy already received.
+	A duration is a positive integer followed by
 	`h` or `d`. A tracked file conflicts. Back up and review any separate
 	migration of a file that already occurs in project history.
 del::
@@ -94,8 +189,24 @@ id::
 	Print this account's full public device ID. Only give it to a publisher
 	after verifying that it belongs to the intended recipient.
 link::
-	Publish an encrypted offer on this checkout's origin. A plain link starts a
-	background publisher; use `--foreground` to see its progress and `--stop`
+	In direct mode, omit `--to` to pair interactively. A bare link offers
+	only unexpired, eligible local directories. Use `--file` or `--dir`
+	to select one registered path explicitly, including a local-only
+	snapshot. The invitation uses the discovery and fingerprint checks
+	described under `invite`. Without a terminal, specify one path
+	and a paired recipient with `--to`.
++
+In either case the device must satisfy any protected `xfile.allowedDevice`
+restriction. Only the confirmed device can fetch the displayed snapshots.
+A refresh, expiry, withdrawal or stopping the foreground link ends access
+through that link. The stored recipient list does not change. Use
+`git xfile invite --dir=xfdoc` for a persistent directory grant.
++
+For Git-origin compatibility, explicitly select `xfile.linkBackend=git`
+in protected configuration on both devices. This mode writes encrypted
+control records to the origin and requires permission to write the
+project's XFile refs. In this mode a plain link starts a
+background publisher; use `--foreground` to see its progress and `--stop`
 	to take it offline. Automatic scope includes new ordinary directory
 	registrations. An explicit saved directory selection is restored exactly.
 	Use `--auto` to switch back to eligible directories. Stop an active service
@@ -103,9 +214,10 @@ link::
 +
 A dev.6 registration does not contain a reliable automatic sharing preference.
 Select an existing directory explicitly with `--dir=<path>`. An explicit
-`--all` grants access to all current unexpired local directory snapshots,
-including individually scoped or local-only directories. Use these overrides
-only for a deliberate grant. A changed device admission policy needs explicit
+`--all` freezes the current set of eligible unexpired directories. Unlike
+earlier versions, broad selection excludes local-only directories, individual
+grants and old records without a sharing preference. Use `--dir=<path>` to
+authorize one such directory deliberately. A changed device admission policy needs explicit
 scope confirmation where a prior policy is recorded.
 +
 To publish a single file for one recipient through the Git origin, get the
@@ -117,7 +229,7 @@ per device and project. Both endpoints need dev.7 for single-file Git offers.
 +
 ------------
 git xfile add --local-only -- model.step
-git xfile link --file=model.step --to=<receiver-id>
+git -c xfile.linkBackend=git xfile link --file=model.step --to=<receiver-id>
 ------------
 +
 In a fresh receiving checkout, use `git xfile clone --file=model.step` or
@@ -127,22 +239,24 @@ for an origin offer in such a checkout.
 +
 Both endpoints need permission to update the repository's `refs/xfile/v6/`
 namespace with noninteractive Git credentials, and must use identical origin
-URLs. Each requester proves possession of its device key. By default, choosing
-the scope admits writers to the request namespace. Set one or more protected
-`xfile.allowedDevice` values (64-digit hexadecimal public keys) before linking
-to restrict that policy. A regular Git clone does not request a grant on origin.
+URLs. Each requester proves possession of its device key. Earlier versions admitted
+writers to the request namespace by default. Directory links now require
+one or more `xfile.allowedDevice` values in protected configuration.
+A repository-local setting cannot grant access. For single-file links,
+`--to` supplies the recipient and must respect any configured restriction. A regular Git clone does not request a grant on origin.
 +
 The ref names disclose device public keys and relationships. Host labels, TCP
 candidates, directory names and per-device grants are encrypted. File bytes
 travel on authenticated peer streams. Direct TCP can run in either direction.
-UDP STUN observes an egress address; a TCP connection must succeed independently.
-Protected `xfile.stun` accepts `off` or an observer host and port. Two networks
-that block both TCP directions require a relay. An existing enrolled deployment
+No STUN server is contacted by default. Setting `xfile.stun` in protected
+configuration to an observer host and port discloses the client's egress
+address to that server. TCP reachability is checked independently.
+Two networks that block both TCP directions require a relay. An existing enrolled deployment
 can select protected `xfile.linkBackend=coordinator` on both devices.
 invite::
 	Open a five-minute invitation for one peer. Use `--dir` for an
-	exact published directory or `--all` for all current, unexpired,
-	locally published directories (up to 128). The publisher prints the
+	exact published directory or `--all` for current, unexpired directories
+	eligible for automatic sharing (up to 128). The publisher prints the
 	grant scope. Both devices must have the same exact Git origin URL.
 	Select the invitation on the receiver, compare all six fingerprint
 	groups on both devices, and type `yes` on each if they match. Use
@@ -168,22 +282,32 @@ address and forward both ports. Keep the advertised data port number
 on the receiver-facing side. During an invitation, discovery reveals
 the device label and lets observers test guesses of the Git origin.
 clone::
-	On a Git-linked project, fetch the available advertisements, request device
+	In direct mode, request a named file or directory, or choose
+	interactively. The `--all` option requires an explicit discovery backend.
+	In Git-origin mode, fetch the available advertisements, request device
 	access, then select a publisher and directory in the terminal. Use
 	`--host=<name> --all` for one publisher or `--all` for all authorized
 	publishers. The publisher must remain online during transfer.
 +
 	Fetch from an authenticated peer in the current tree. A host or IP
 	selects an endpoint, while the paired public key establishes identity.
-	In a terminal, omitting path selectors opens a directory menu.
+	In a terminal, omitting path selectors opens an item menu.
 	A new peer can be discovered or reached via `--connect`. Previously
 	paired peers can be selected while they are serving. Choose a
-	directory number or `all` for the chosen source, then confirm the byte
+	file or directory by number, or choose `all` for directories only. Confirm the byte
 	count. Each directory is verified and applied separately. A failure
 	stops the batch and reports progress. File selectors and noninteractive
 	explicit fetches retain their existing behavior.
 	Use `--sealed-only` to retain encrypted content without materializing it.
 
+WORKTREE PROTECTION
+-------------------
+If the candidates include an XFile-protected path, both `git clean`
+and its dry run refuse the whole selection before listing or deleting
+any candidate. Withdrawing a publication leaves the file and its
+protection in place. See linkgit:git-xfile--service[1] for how to
+release an unused rule.
+
 SECURITY AND AVAILABILITY
 -------------------------
 Keep the wrapping key, local device state and working copy on devices you
@@ -192,25 +316,6 @@ plaintext copy or version key can retain it. If the only remaining source is
 offline, pending items cannot be fetched. Native device services require
 a supported POSIX build, such as Linux or macOS.
 
-AFTER GIT CLONE
----------------
-A regular interactive clone performs a short invitation lookup after
-checkout. Without a matching invitation or target profile the checkout
-finishes without enrolling a device. Quiet, nonterminal, bare, and
-no-checkout clones skip the default interactive lookup.
-Set `xfile.autoClone=off` in protected configuration to disable it,
-or `GIT_TERMINAL_PROMPT=0` to suppress interactive terminal prompts.
-A transfer failure leaves the ordinary checkout available.
-
-For preapproved noninteractive selections, set `xfile.autoClone` to
-`approved` and `xfile.autoOrigin` to the exact trusted Git remote URL
-in protected Git configuration. Add xfile.autoPick
-values such as file=private/demo or dir=CAD. Optionally set xfile.autoHost.
-Automatic transfers require the corresponding locally paired worktree,
-device keys and explicit item grants. Initialization of the new repository
-cannot enable this option for the user. An incomplete XFile transfer
-reports a warning and leaves the ordinary Git checkout available.
-
 TRANSFER COMPATIBILITY
 ----------------------
 Modern peers negotiate separately authenticated streams to the chosen
diff --git a/GIT-BUILD-OPTIONS.in b/GIT-BUILD-OPTIONS.in
index 0a9884e0ade556c7c01f5efff29b7a9778cc80d9..39159d98b8b11cf6ffb797d9afb6be86af3bbede 100644
--- a/GIT-BUILD-OPTIONS.in
+++ b/GIT-BUILD-OPTIONS.in
@@ -31,6 +31,7 @@ NO_PTHREADS=@NO_PTHREADS@
 NO_PYTHON=@NO_PYTHON@
 NO_REGEX=@NO_REGEX@
 NO_UNIX_SOCKETS=@NO_UNIX_SOCKETS@
+NO_XFILE_ENGINE=@NO_XFILE_ENGINE@
 PAGER_ENV=@PAGER_ENV@
 PERL_LOCALEDIR=@PERL_LOCALEDIR@
 PERL_PATH=@PERL_PATH@
diff --git a/Makefile b/Makefile
index 925f3e247175e4a398def4ce73d34c6c187788c9..11b4b13524da371c730e4321e8f13e0eab8654e1 100644
--- a/Makefile
+++ b/Makefile
@@ -1362,31 +1362,9 @@ LIB_OBJS += wildmatch.o
 LIB_OBJS += worktree.o
 LIB_OBJS += wrapper.o
 LIB_OBJS += write-or-die.o
-LIB_OBJS += xfile/protect.o
-LIB_OBJS += xfile/xfunicode.o
-ifeq ($(filter Windows MINGW,$(uname_S)),)
-LIB_OBJS += xfile/xfaudit.o
-LIB_OBJS += xfile/xfcrypto.o
-LIB_OBJS += xfile/xfkeychain.o
-LIB_OBJS += xfile/xfrange.o
-LIB_OBJS += xfile/xfrate.o
-LIB_OBJS += xfile/xfgrant.o
-LIB_OBJS += xfile/xfhub.o
-LIB_OBJS += xfile/xfinvite.o
-LIB_OBJS += xfile/xflink-config.o
-LIB_OBJS += xfile/xflink-transport.o
-LIB_OBJS += xfile/xflink-service.o
-LIB_OBJS += xfile/xfbulletin.o
-LIB_OBJS += xfile/xfrgit.o
-LIB_OBJS += xfile/xfrnet.o
-LIB_OBJS += xfile/xfrpublish.o
-LIB_OBJS += xfile/xflan.o
-LIB_OBJS += xfile/xfnoise.o
-LIB_OBJS += xfile/xfpeer.o
-LIB_OBJS += xfile/xfprofile.o
-LIB_OBJS += xfile/xfrelay.o
-LIB_OBJS += xfile/xfvault.o
-endif
+LIB_OBJS += xfile/protect/path.o
+LIB_OBJS += xfile/protect/protect.o
+LIB_OBJS += xfile/protect/xfunicode.o
 LIB_OBJS += ws.o
 LIB_OBJS += wt-status.o
 LIB_OBJS += xdiff-interface.o
@@ -1621,6 +1599,55 @@ GIT_VERSION_OVERRIDE := $(GIT_VERSION)
 
 # what 'all' will build and 'install' will install in gitexecdir,
 # excluding programs for built-in commands
+# The device service is optional. Git always retains local protection.
+ifeq ($(filter Windows MINGW,$(uname_S)),)
+ifndef NO_XFILE_ENGINE
+PROGRAMS += xfile-engine$X
+XFILE_ENGINE_OBJS = xfile/cli/engine.o
+XFILE_ENGINE_OBJS += xfile/cli/options.o
+XFILE_ENGINE_OBJS += xfile/core/core.o
+XFILE_ENGINE_OBJS += xfile/core/discovery.o
+XFILE_ENGINE_OBJS += xfile/core/pairing.o
+XFILE_ENGINE_OBJS += xfile/core/session.o
+XFILE_ENGINE_OBJS += xfile/core/xflink-config.o
+XFILE_ENGINE_OBJS += xfile/core/xflink-service.o
+XFILE_ENGINE_OBJS += xfile/crypto/xfcrypto.o
+XFILE_ENGINE_OBJS += xfile/crypto/xfnoise.o
+XFILE_ENGINE_OBJS += xfile/identity/identity.o
+XFILE_ENGINE_OBJS += xfile/identity/xfprofile.o
+XFILE_ENGINE_OBJS += xfile/protect/registry.o
+XFILE_ENGINE_OBJS += xfile/transport/xfbulletin.o
+XFILE_ENGINE_OBJS += xfile/transport/xfgrant.o
+XFILE_ENGINE_OBJS += xfile/transport/xfhub.o
+XFILE_ENGINE_OBJS += xfile/transport/xfinvite.o
+XFILE_ENGINE_OBJS += xfile/transport/xflan.o
+XFILE_ENGINE_OBJS += xfile/transport/xflink-transport.o
+XFILE_ENGINE_OBJS += xfile/transport/xfpeer.o
+XFILE_ENGINE_OBJS += xfile/transport/xfrange.o
+XFILE_ENGINE_OBJS += xfile/transport/xfrate.o
+XFILE_ENGINE_OBJS += xfile/transport/xfrelay.o
+XFILE_ENGINE_OBJS += xfile/transport/xfturn.o
+XFILE_ENGINE_OBJS += xfile/transport/xfrgit.o
+XFILE_ENGINE_OBJS += xfile/transport/xfrnet.o
+XFILE_ENGINE_OBJS += xfile/transport/xfrpublish.o
+XFILE_ENGINE_OBJS += xfile/vault/apply.o
+XFILE_ENGINE_OBJS += xfile/vault/gc.o
+XFILE_ENGINE_OBJS += xfile/vault/parts.o
+XFILE_ENGINE_OBJS += xfile/vault/recovery.o
+XFILE_ENGINE_OBJS += xfile/vault/snapshot.o
+XFILE_ENGINE_OBJS += xfile/vault/stream.o
+XFILE_ENGINE_OBJS += xfile/vault/xfaudit.o
+XFILE_ENGINE_OBJS += xfile/vault/xfvault.o
+ifdef XFILE_OPENSSL_PREFIX
+XFILE_ENGINE_OBJS += xfile/crypto/xfopenssl.o
+xfile/crypto/xfopenssl.o: EXTRA_CPPFLAGS += -I$(XFILE_OPENSSL_PREFIX)/include
+XFILE_LIBS = -L$(XFILE_OPENSSL_PREFIX)/lib -lcrypto
+else
+XFILE_ENGINE_OBJS += xfile/crypto/xfportable.o
+endif
+endif
+endif
+
 ALL_PROGRAMS = $(PROGRAMS) $(SCRIPTS)
 ALL_COMMANDS_TO_INSTALL = $(ALL_PROGRAMS)
 ifeq (,$(SKIP_DASHED_BUILT_INS))
@@ -1890,10 +1917,6 @@ else
 	EXTLIBS += -lz
 endif
 
-ifeq ($(uname_S),Darwin)
-	EXTLIBS += -framework Security -framework CoreFoundation
-endif
-
 ifndef NO_OPENSSL
 	OPENSSL_LIBSSL = -lssl
         ifdef OPENSSLDIR
@@ -2711,6 +2734,13 @@ git.sp git.s git.o: EXTRA_CPPFLAGS = \
 	'-DGIT_MAN_PATH="$(mandir_relative_SQ)"' \
 	'-DGIT_INFO_PATH="$(infodir_relative_SQ)"'
 
+ifdef XFILE_ENGINE_OBJS
+git$X: | xfile-engine$X
+xfile-engine$X: $(XFILE_ENGINE_OBJS) GIT-LDFLAGS $(GITLIBS)
+	$(QUIET_LINK)$(CC) $(ALL_CFLAGS) -o $@ $(ALL_LDFLAGS) \
+		$(filter %.o,$^) $(XFILE_LIBS) $(LIBS)
+endif
+
 git$X: git.o GIT-LDFLAGS $(BUILTIN_OBJS) $(GITLIBS)
 	$(QUIET_LINK)$(CC) $(ALL_CFLAGS) -o $@ $(ALL_LDFLAGS) \
 		$(filter %.o,$^) $(LIBS)
@@ -2905,6 +2935,11 @@ GIT_OBJS += $(LIB_OBJS)
 GIT_OBJS += $(BUILTIN_OBJS)
 GIT_OBJS += common-main.o
 GIT_OBJS += git.o
+OBJECTS += $(XFILE_ENGINE_OBJS)
+ifdef XFILE_ENGINE_OBJS
+OBJECTS += xfile/tests/core.o
+OBJECTS += xfile/tests/stream.o
+endif
 .PHONY: git-objs
 git-objs: $(GIT_OBJS)
 
@@ -2939,7 +2974,7 @@ PRECOMPILED_HEADER_GCH := $(addsuffix .gch,$(PRECOMPILED_HEADER))
 ifndef NO_PRECOMPILED_HEADER
 # The XFile storage engine handles raw POSIX names. Git's Darwin directory
 # wrappers cannot be mixed with native fdopendir() handles.
-PRECOMPILED_HEADER_USERS := $(filter-out xfile/xf%.o $(COMPAT_OBJS) $(REFTABLE_OBJS) $(patsubst %.c,%.o,$(THIRD_PARTY_SOURCES)),$(OBJECTS))
+PRECOMPILED_HEADER_USERS := $(filter-out xfile/%.o $(COMPAT_OBJS) $(REFTABLE_OBJS) $(patsubst %.c,%.o,$(THIRD_PARTY_SOURCES)),$(OBJECTS))
 endif
 
 dep_files := $(foreach f,$(OBJECTS) $(PRECOMPILED_HEADER_GCH),$(dir $f).depend/$(notdir $f).d)
@@ -3349,7 +3384,7 @@ GIT-PREFIX: FORCE
 		echo "$$FLAGS" >GIT-PREFIX; \
 	fi
 
-TRACK_CFLAGS = $(CC):$(subst ','\'',$(ALL_CFLAGS)):$(USE_GETTEXT_SCHEME)
+TRACK_CFLAGS = $(CC):$(subst ','\'',$(ALL_CFLAGS)):$(USE_GETTEXT_SCHEME):$(XFILE_OPENSSL_PREFIX)
 
 GIT-CFLAGS: FORCE
 	@FLAGS='$(TRACK_CFLAGS)'; \
@@ -3411,6 +3446,7 @@ GIT-BUILD-OPTIONS: FORCE
 		-e "s|@NO_PYTHON@|\'$(NO_PYTHON)\'|" \
 		-e "s|@NO_REGEX@|\'$(NO_REGEX)\'|" \
 		-e "s|@NO_UNIX_SOCKETS@|\'$(NO_UNIX_SOCKETS)\'|" \
+		-e "s|@NO_XFILE_ENGINE@|\'$(if $(XFILE_ENGINE_OBJS),,YesPlease)\'|" \
 		-e "s|@PAGER_ENV@|\'$(PAGER_ENV)\'|" \
 		-e "s|@PERL_LOCALEDIR@|\'$(perl_localedir_SQ)\'|" \
 		-e "s|@PERL_PATH@|\'$(PERL_PATH_SQ)\'|" \
@@ -3479,6 +3515,18 @@ perf: all
 
 .PRECIOUS: $(TEST_OBJS)
 
+ifdef XFILE_ENGINE_OBJS
+all:: test-xfile-core$X test-xfile-stream$X
+
+test-xfile-core$X: xfile/tests/core.o $(filter xfile/core/core.o xfile/protect/registry.o xfile/identity/%.o xfile/vault/%.o xfile/crypto/%.o,$(XFILE_ENGINE_OBJS)) GIT-LDFLAGS $(GITLIBS)
+	$(QUIET_LINK)$(CC) $(ALL_CFLAGS) -o $@ $(ALL_LDFLAGS) \
+		$(filter %.o,$^) $(XFILE_LIBS) $(LIBS)
+
+test-xfile-stream$X: xfile/tests/stream.o $(filter xfile/vault/%.o xfile/crypto/%.o,$(XFILE_ENGINE_OBJS)) GIT-LDFLAGS $(GITLIBS)
+	$(QUIET_LINK)$(CC) $(ALL_CFLAGS) -o $@ $(ALL_LDFLAGS) \
+		$(filter %.o,$^) $(XFILE_LIBS) $(LIBS)
+endif
+
 t/helper/test-tool$X: $(patsubst %,t/helper/%,$(TEST_BUILTINS_OBJS)) $(UNIT_TEST_DIR)/test-lib.o
 
 t/helper/test-%$X: t/helper/test-%.o GIT-LDFLAGS $(GITLIBS)
@@ -3955,7 +4003,7 @@ clean: profile-clean coverage-clean cocciclean
 	$(RM) headless-git.o
 	$(RM) $(LIB_FILE)
 	$(RM) $(ALL_PROGRAMS) $(SCRIPT_LIB) $(BUILT_INS) $(OTHER_PROGRAMS)
-	$(RM) $(TEST_PROGRAMS)
+	$(RM) $(TEST_PROGRAMS) test-xfile-core$X test-xfile-stream$X
 	$(RM) $(FUZZ_PROGRAMS)
 	$(RM) $(SP_OBJ)
 	$(RM) $(HCC)
@@ -4007,7 +4055,8 @@ endif
 
 ### Check documentation
 #
-ALL_COMMANDS = $(ALL_COMMANDS_TO_INSTALL) $(SCRIPT_LIB)
+# The XFile engine is a private helper, with no public command name.
+ALL_COMMANDS = $(filter-out xfile-engine$X,$(ALL_COMMANDS_TO_INSTALL)) $(SCRIPT_LIB)
 ALL_COMMANDS += git
 ALL_COMMANDS += git-citool
 ALL_COMMANDS += git-gui
diff --git a/builtin/checkout.c b/builtin/checkout.c
index 44ac50f86a68152e2dceb9c841fb3fc2b29ad3bc..1f1370c18d458730b3872873d08a258ba0ec22ea 100644
--- a/builtin/checkout.c
+++ b/builtin/checkout.c
@@ -6,6 +6,7 @@
 #include "branch.h"
 #include "cache-tree.h"
 #include "checkout.h"
+#include "xfile/protect/protect.h"
 #include "commit.h"
 #include "config.h"
 #include "diff.h"
@@ -478,6 +479,15 @@ static int checkout_worktree(const struct checkout_opts *opts,
 	state.refresh_cache = 1;
 	state.istate = the_repository->index;
 
+	/* Pathspec restores bypass unpack-trees' update preflight. Check
+	 * the entire selection before writing even an unrelated path. */
+	for (pos = 0; pos < state.istate->cache_nr; pos++) {
+		const struct cache_entry *ce = state.istate->cache[pos];
+
+		if ((ce->ce_flags & CE_MATCHED) && xfile_protected(the_repository, ce->name))
+			die(_("refusing to overwrite XFile-protected path: %s"), ce->name);
+	}
+
 	mem_pool_init(&ce_mem_pool, 0);
 	get_parallel_checkout_configs(&pc_workers, &pc_threshold);
 	init_checkout_metadata(&state.meta, info->refname,
diff --git a/builtin/clean.c b/builtin/clean.c
index a75fc9ccd45293067ec4ac6add1557dc60718d00..5f3e308a8c4e69adbc8d6fbb1b2abafa17808b9e 100644
--- a/builtin/clean.c
+++ b/builtin/clean.c
@@ -10,7 +10,7 @@
 #define DISABLE_SIGN_COMPARE_WARNINGS
 
 #include "builtin.h"
-#include "xfile/protect.h"
+#include "xfile/protect/protect.h"
 #include "abspath.h"
 #include "config.h"
 #include "dir.h"
@@ -1042,17 +1042,30 @@ int cmd_clean(int argc,
 		if (S_ISDIR(st.st_mode) && !remove_directories)
 			continue;
 
-		if (!dry_run && xfile_protected(repo, ent->name))
+		if (xfile_protected(repo, ent->name))
 			die(_("refusing to clean XFile-protected path: %s"), ent->name);
 		rel = relative_path(ent->name, prefix, &buf);
-		string_list_append(&del_list, rel);
+		string_list_append(&del_list, rel)->util = ent;
 	}
 
-	dir_clear(&dir);
-
-	if (interactive && del_list.nr > 0)
+	if (interactive && del_list.nr > 0) {
 		interactive_main_loop();
 
+		/*
+		 * A different process may have registered a path while we
+		 * waited for input. Check all selected names before removing
+		 * any of them. The displayed names can be prefix-relative.
+		 */
+		xfile_clear_rules(repo);
+		for_each_string_list_item(item, &del_list) {
+			const struct dir_entry *ent = item->util;
+
+			if (xfile_protected(repo, ent->name))
+				die(_("refusing to clean XFile-protected path: %s"), ent->name);
+		}
+	}
+	dir_clear(&dir);
+
 	for_each_string_list_item(item, &del_list) {
 		struct stat st;
 
diff --git a/builtin/clone.c b/builtin/clone.c
index 0f60379edb08fc7c0fdd45bc2d555649c8598eaf..4b9929b980f7c26f3079a38466377780cbd2d3c8 100644
--- a/builtin/clone.c
+++ b/builtin/clone.c
@@ -20,10 +20,8 @@
 #include "environment.h"
 #include "gettext.h"
 #include "hex.h"
-#include "hash.h"
 #include "lockfile.h"
 #include "parse-options.h"
-#include "parse.h"
 #include "refs.h"
 #include "refspec.h"
 #include "object-file.h"
@@ -49,9 +47,6 @@
 #include "hook.h"
 #include "bundle.h"
 #include "bundle-uri.h"
-#ifdef __APPLE__
-#include <mach-o/dyld.h>
-#endif
 
 /*
  * Overall FIXMEs:
@@ -62,109 +57,6 @@
  *
  */
 
-/* Silent fetches require a locally approved origin and selection. In a real
- * terminal an invitation may instead be chosen and accepted after checkout. */
-enum xfile_clone_mode { XFILE_ASK, XFILE_APPROVED, XFILE_OFF };
-struct xfile_clone_options {
-	enum xfile_clone_mode mode;
-	const char *origin, *host;
-	struct string_list selected;
-};
-
-static int xfile_clone_config(const char *key, const char *val,
-			     const struct config_context *ctx UNUSED, void *arg)
-{
-	struct xfile_clone_options *o = arg;
-	if (!strcmp(key, "xfile.autoclone"))
-		o->mode = val && !strcmp(val, "approved") ? XFILE_APPROVED :
-			  val && !strcmp(val, "ask") ? XFILE_ASK : XFILE_OFF;
-	else if (!strcmp(key, "xfile.autoorigin"))
-		o->origin = val;
-	else if (!strcmp(key, "xfile.autohost"))
-		o->host = val;
-	else if (!strcmp(key, "xfile.autopick") && val &&
-		 (starts_with(val, "file=") || starts_with(val, "dir=")))
-		string_list_append(&o->selected, val);
-	return 0;
-}
-
-/* Never search PATH for a helper while unlocking private data. */
-static char *xfile_self_executable(void)
-{
-#ifdef __linux__
-	return access("/proc/self/exe", X_OK) ? NULL : xstrdup("/proc/self/exe");
-#elif defined(__APPLE__)
-	uint32_t size = 0;
-	char *buf;
-	_NSGetExecutablePath(NULL, &size);
-	if (!size) return NULL;
-	buf = xmalloc(size);
-	if (_NSGetExecutablePath(buf, &size) || !is_absolute_path(buf)) {
-		free(buf);
-		return NULL;
-	}
-	return buf;
-#else
-	return NULL;
-#endif
-}
-
-static void xfile_after_clone(const char *origin, const char *tree, int quiet)
-{
-	struct xfile_clone_options o = { .selected = STRING_LIST_INIT_DUP };
-	struct string_list_item *item;
-	char *exe = NULL;
-	git_protected_config(xfile_clone_config, &o);
-	if (o.mode == XFILE_OFF)
-		goto done;
-	if (o.mode == XFILE_ASK &&
-	    (quiet || !isatty(0) || !isatty(2) || !git_env_bool("GIT_TERMINAL_PROMPT", 1)))
-		goto done;
-	if (o.mode == XFILE_APPROVED && (!o.origin || !origin || strcmp(o.origin, origin)))
-		goto done;
-	exe = xfile_self_executable();
-	if (!exe)
-		goto done;
-	if (o.mode == XFILE_ASK) {
-		struct child_process child = CHILD_PROCESS_INIT;
-		const struct git_hash_algo *algo = &hash_algos[GIT_HASH_SHA256];
-		struct git_hash_ctx hash;
-		unsigned char digest[GIT_SHA256_RAWSZ];
-
-		if (!origin)
-			goto done;
-		git_hash_init(&hash, algo);
-		git_hash_update(&hash, origin, strlen(origin));
-		git_hash_final(digest, &hash);
-		child.dir = tree;
-		sanitize_repo_env(&child.env);
-		strvec_pushf(&child.env, "GIT_XFILE_CLONE_ORIGIN_HASH=%s",
-			     hash_to_hex_algop(digest, algo));
-		strvec_pushl(&child.args, exe, "xfile", "clone", "--interactive", "--after-clone", NULL);
-		if (run_command(&child))
-			warning(_("XFile transfer pending; retry git xfile clone in the new checkout"));
-		goto done;
-	}
-	for_each_string_list_item(item, &o.selected) {
-		struct child_process child = CHILD_PROCESS_INIT;
-		strvec_push(&child.args, exe);
-		child.no_stdin = 1;
-		child.dir = tree;
-		sanitize_repo_env(&child.env);
-		strvec_pushl(&child.args, "xfile", "clone", NULL);
-		strvec_pushf(&child.args, "--%s", item->string);
-		if (o.host)
-			strvec_pushf(&child.args, "--host=%s", o.host);
-		if (run_command(&child)) {
-			warning(_("XFile selection pending; retry git xfile clone in the new checkout"));
-			break;
-		}
-	}
-done:
-	free(exe);
-	string_list_clear(&o.selected, 0);
-}
-
 struct clone_opts {
 	int wants_head;
 	int detach;
@@ -1836,11 +1728,6 @@ int cmd_clone(int argc,
 	free_refs(mapped_refs);
 	free_refs(remote_head_points_at);
 	free(unborn_head);
-	if (!err && !option_bare && !option_no_checkout && work_tree) {
-		/* An interrupt at a pairing prompt follows a completed checkout. */
-		junk_mode = JUNK_LEAVE_ALL;
-		xfile_after_clone(repo, work_tree, option_verbosity < 0);
-	}
 	free(dir);
 	free(path);
 	free(repo_to_free);
diff --git a/builtin/update-index.c b/builtin/update-index.c
index cc8cba58f75c3ff3a4a280c7abc329ba2e0f4e07..d4fe62b47c0df86c862351766f53b28ed89dd551 100644
--- a/builtin/update-index.c
+++ b/builtin/update-index.c
@@ -8,7 +8,7 @@
 #define DISABLE_SIGN_COMPARE_WARNINGS
 
 #include "builtin.h"
-#include "xfile/protect.h"
+#include "xfile/protect/protect.h"
 #include "config.h"
 #include "environment.h"
 #include "gettext.h"
diff --git a/builtin/xfile.c b/builtin/xfile.c
index fd7b992bdd86c3ed1881b6eee63eed71d3ef4dc4..aae5d86ea205d54b781573916cc4bfc7bd123a0b 100644
--- a/builtin/xfile.c
+++ b/builtin/xfile.c
@@ -1,52 +1,53 @@
 #include "builtin.h"
-#include "config.h"
 #include "abspath.h"
-#include "dir.h"
-#include "json-writer.h"
-#include "lockfile.h"
-#include "path.h"
-#include "parse.h"
-#include "quote.h"
-#include "repository.h"
-#include "read-cache-ll.h"
-#include "setup.h"
+#include "exec-cmd.h"
+#include "gettext.h"
 #include "strbuf.h"
-#include "xfile/protect.h"
+#include "strvec.h"
+#include "xfile/cli/api.h"
+#ifdef __APPLE__
+#include <mach-o/dyld.h>
+#endif
 
 static const char xfile_quick_help[] =
 	"Share working files directly between devices in the same Git project.\n"
 	"\n"
-	"  On the publisher:\n"
-	"    git xfile add xfdoc          Register a directory on this device.\n"
-	"    git xfile link               Publish eligible directories to project writers.\n"
+	"  In two checkouts with the same origin, on the publisher:\n"
+	"    git xfile add xfdoc\n"
+	"    git xfile link                       Offer eligible directories.\n"
+	"  For just one file, use these two commands instead:\n"
+	"    git xfile add -- model.step\n"
+	"    git xfile link --file=model.step\n"
 	"  On the receiver:\n"
-	"    git xfile clone              Choose a publisher and what to download.\n"
-	"\n"
-	"  Send just one file to one device:\n"
-	"    git xfile id                              Receiver: show the public device ID.\n"
-	"    git xfile add --local-only -- model.step  Publisher: register the file privately.\n"
-	"    git xfile link --file=model.step --to=<device-id>\n"
-	"    git xfile clone                           Receiver: choose the offered file.\n"
+	"    git xfile clone                      Select the invitation and item.\n"
+	"  Compare both fingerprints before confirming on each device.\n"
+	"  Keep the publisher running until done. Stop sharing with Ctrl-C.\n"
 	"\n"
-	"Keep the publisher online. Use git xfile link --stop before changing a running share.\n"
+	"  Already paired? Use your paired names for alpha and beta:\n"
+	"    git xfile link --file=model.step --to=beta\n"
+	"    git xfile list --available\n"
+	"    git xfile clone --host=alpha --file=model.step\n"
 	"Use git xfile list to see local entries, or git xfile --help-all for all options.";
 
 static const char xfile_usage[] =
 	"usage: git xfile add [--dry-run] [--to=<device>...] [--serve-via=<device>...] [--local-only] [--ttl=<duration>] -- <path>\n"
+	"   or: git xfile config [(stun | turn) [<host>:<port> | off]]\n"
 	"   or: git xfile id\n"
 	"   or: git xfile del -- <path>\n"
 	"   or: git xfile clean\n"
+	"   or: git xfile link (--dir=<path> | --file=<path>) [--to=<paired-device>]\n"
 	"   or: git xfile link [--dir=<path> | --all | --auto] [--name=<alias>] [--foreground] | --stop\n"
 	"   or: git xfile link --file=<path> --to=<device-id-or-paired-alias> [--name=<alias>] [--foreground]\n"
-	"   or: git xfile clone [--host=<name-or-address>] [--dir=<path> | --all] [--sealed-only]\n"
-	"   or: git xfile list [--available] [--json]\n"
+	"   or: git xfile clone [--timeout=<seconds>] [--host=<name-or-address>] [--dir=<path> | --all] [--sealed-only]\n"
+	"   or: git xfile list [--available [--timeout=<seconds>]] [--json]\n"
 	"   or: git xfile invite (--dir=<path> | --all) [--name=<alias>] [--interface=<IPv4-or-none>] [--port=<port>] [--data-port=<port>] [--code]\n"
-	"   or: git xfile clone [--interactive] [--connect=tcp:<IPv4>:<port>] [--name=<alias>] [--interface=<IPv4-or-none>] [--code]\n"
-	"   or: git xfile clone [--host=<name-or-address>] [--dir=<name> | --file=<path>] [--sealed-only]";
+	"   or: git xfile clone [--timeout=<seconds>] [--interactive] [--connect=tcp:<IPv4>:<port>] [--name=<alias>] [--interface=<IPv4-or-none>] [--code]\n"
+	"   or: git xfile clone [--timeout=<seconds>] [--host=<name-or-address>] [--dir=<name> | --file=<path>] [--sealed-only]";
 
 static const char xfile_link_help[] =
-	"link --auto uses automatically shareable directories after a saved selection.\n"
-	"link --all explicitly grants access to all current local directory snapshots, including private ones.";
+	"A direct link without --to pairs one device in a terminal.\n"
+	"With a discovery backend, --auto restores the default directory selection.\n"
+	"link --all and invite --all skip private directories. Use --dir for an explicit grant.";
 
 static const char service_usage[] =
 	"usage: git xfile--service identity init\n"
@@ -54,7 +55,6 @@ static const char service_usage[] =
 	"   or: git xfile--service hub enroll --bundle=<file>\n"
 	"   or: git xfile--service hub run --listen=tcp:<address>:<port>\n"
 	"   or: git xfile--service identity show\n"
-	"   or: git xfile--service keychain import\n"
 	"   or: git xfile--service audit [--json]\n"
 	"   or: git xfile--service config check --file <profile>\n"
 	"   or: git xfile--service config import --file <profile>\n"
@@ -64,1042 +64,55 @@ static const char service_usage[] =
 	"   or: git xfile--service protect release -- <path>";
 
 #ifndef _WIN32
-# include "xfile/xfpeer.h"
-# include "xfile/xfinvite.h"
-# include "xfile/xfpair-store.h"
-# include "xfile/xfrelay.h"
-# include "xfile/xflink-config.h"
-# include "xfile/xfbulletin.h"
-# include "xfile/xflink-service.h"
-# include "xfile/xfcrypto.h"
-# include <sys/file.h>
-
-static const char *const reasons[] = {
-	"ok", "operation failed", "invalid argument, use git xfile -h",
-	"working tree, tracked path, or local data conflicts with this operation",
-	"identity, unlock file, or paired workspace profile is unavailable",
-	"no accessible authorized source", "authentication, protocol, or integrity failure",
-	"storage or I/O failure", "select one source or item explicitly"
-};
-
-struct listing {
-	int json;
-	struct json_writer jw;
-};
-
-static int print_item(const struct xv_item *item, void *data)
-{
-	struct listing *list = data;
-	const char *state = item->expires && (uint64_t)time(NULL) >= item->expires ?
-				    "expired" :
-			    item->received ? (item->materialized ? "ready" : "sealed") :
-					     "published";
-	if (list->json) {
-		jw_array_inline_begin_object(&list->jw);
-		jw_object_string(&list->jw, "path", item->path);
-		jw_object_string(&list->jw, "kind", item->kind == 'd' ? "dir" : "file");
-		jw_object_string(&list->jw, "state", state);
-		jw_object_intmax(&list->jw, "bytes", item->bytes);
-		jw_object_intmax(&list->jw, "expires", item->expires);
-		jw_end(&list->jw);
-	} else
-		printf("%s\t%s\t%s\n", state, item->kind == 'd' ? "dir" : "file", item->path);
-	return 0;
-}
-
-static int same_or_below(const char *path, const char *root)
-{
-	size_t n = strlen(root);
-	return !strncmp(path, root, n) && (path[n] == '/' || !path[n] || (n == 1 && root[0] == '/'));
-}
-
-static int owned_dir(const char *path, int create)
-{
-	struct stat st;
-	if (lstat(path, &st) && errno == ENOENT && create) {
-		if (mkdir(path, 0700) && errno != EEXIST)
-			return 7;
-	}
-	if (lstat(path, &st))
-		return errno == ENOENT ? 5 : 7;
-	if (!S_ISDIR(st.st_mode) || st.st_uid != geteuid() || (st.st_mode & 077)) {
-		error("XFile vault directory must be private and owned by the current user: %s", path);
-		return 4;
-	}
-	return 0;
-}
-
-/* A worktree can be removed and another repository cloned at the same path.
- * Keep its random local instance outside every Git object and ref. Use a
- * separate domain-bound digest for the workspace profile and exact origin. */
-static int local_record(struct repository *r, const char *name, int create,
-			const unsigned char *expected, unsigned char value[32])
-{
-	char *file = repo_git_path(r, "%s", name);
-	struct lock_file lock = LOCK_INIT;
-	unsigned char in[33];
-	ssize_t n;
-	struct stat st;
-	int fd = -1, wr = -1, rc = 4;
-	if (create) {
-		wr = hold_lock_file_for_update_timeout(&lock, file, LOCK_NO_DEREF, 2000);
-		if (wr < 0) {
-			rc = 7;
-			goto out;
-		}
-	}
-	fd = open(file, O_RDONLY | O_NOFOLLOW | O_NONBLOCK | O_CLOEXEC);
-	if (fd >= 0) {
-		if (fstat(fd, &st) || !S_ISREG(st.st_mode) || st.st_uid != geteuid() ||
-		    st.st_nlink != 1 || st.st_size != 32)
-			goto out;
-		n = read_in_full(fd, in, sizeof(in));
-		if (n != 32 || (expected && memcmp(in, expected, 32)))
-			goto out;
-		memcpy(value, in, 32);
-		rc = 0;
-	} else if (errno == ENOENT) {
-		if (!create) {
-			rc = 5;
-			goto out;
-		}
-		if (expected)
-			memcpy(value, expected, 32);
-		else if (xf_random(value, 32)) {
-			rc = 7;
-			goto out;
-		}
-		rc = 7;
-		if (fchmod(wr, 0600) || write_in_full(wr, value, 32) < 0 || fsync(wr) ||
-		    commit_lock_file(&lock))
-			goto out;
-		rc = 0;
-	}
-out:
-	if (fd >= 0)
-		close(fd);
-	rollback_lock_file(&lock);
-	free(file);
-	return rc;
-}
-
-/* For a local-only publication no profile is necessary. Once a grant or
- * network operation binds this instance, refreshing it requires the same
- * trusted workspace ID and remote. Reusing a former checkout gets a fresh
- * instance even when it has the exact same pathname. */
-static int binding_digest(struct repository *r, const unsigned char workspace[16],
-			  unsigned char digest[32])
-{
-	struct xf_sha256_ctx hash;
-	char *origin = NULL;
-	if (repo_config_get_string(r, "remote.origin.url", &origin) < 0)
-		return 4;
-	xf_sha256_init(&hash);
-	xf_sha256_update(&hash, "git-xfile:workspace-origin", 26);
-	xf_sha256_update(&hash, workspace, 16);
-	if (origin)
-		xf_sha256_update(&hash, origin, strlen(origin));
-	xf_sha256_final(&hash, digest);
-	free(origin);
-	return 0;
-}
-
-static int binding(struct repository *r, const struct xv_ctx *ctx, int network)
-{
-	unsigned char workspace[16], digest[32], stored[32];
-	int rc;
-	if (!network) {
-		rc = local_record(r, "xfile-binding", 0, NULL, stored);
-		if (rc == 5)
-			return 0;
-		if (rc)
-			return rc;
-	}
-	if (xp_workspace(ctx->root, workspace) || binding_digest(r, workspace, digest))
-		return 4;
-	return local_record(r, "xfile-binding", network, digest, stored);
-}
-
-/* Check all effective locations before creating even the first credential.
- * An external vault never makes it safe to put the identity in a checkout. */
-static int overlaps_dir(const char *a, const char *b)
-{
-	return same_or_below(a, b) || same_or_below(b, a);
-}
-
-static int device_paths(struct repository *r, struct strbuf *store)
-{
-	char home[XV_PATH], key[XV_PATH];
-	const char *custom = getenv("XFILE_VAULT_DIR");
-	struct strbuf state = STRBUF_INIT, vault = STRBUF_INIT, unlock = STRBUF_INIT;
-	struct strbuf boundary = STRBUF_INIT;
-	const char *paths[3];
-	size_t i;
-	int rc = 4;
-
-	if (xp_pin_state_path(home) || xp_file_path(key))
-		goto done;
-	strbuf_addstr(store, custom && *custom ? custom : home);
-	if (!is_absolute_path(store->buf) ||
-	    !strbuf_realpath_forgiving(&vault, store->buf, 0) ||
-	    !strbuf_realpath_forgiving(&state, home, 0))
-		goto done;
-	if (*key && (!strbuf_realpath_forgiving(&unlock, key, 0) ||
-		     overlaps_dir(unlock.buf, state.buf) ||
-		     overlaps_dir(unlock.buf, vault.buf)))
-		goto done;
-	if (r) {
-		paths[0] = repo_get_git_dir(r);
-		paths[1] = repo_get_common_dir(r);
-		paths[2] = repo_get_work_tree(r);
-		for (i = 0; i < ARRAY_SIZE(paths); i++) {
-			if (!paths[i])
-				continue;
-			if (!strbuf_realpath(&boundary, paths[i], 0) ||
-			    overlaps_dir(state.buf, boundary.buf) ||
-			    overlaps_dir(vault.buf, boundary.buf) ||
-			    (*key && overlaps_dir(unlock.buf, boundary.buf)))
-				goto done;
-		}
-	}
-	rc = 0;
-done:
-	strbuf_release(&boundary);
-	strbuf_release(&state);
-	strbuf_release(&vault);
-	strbuf_release(&unlock);
-	return rc;
-}
-
-static int prepare_device(struct repository *r, int legacy_local)
-{
-	unsigned char instance[32];
-	int rc = r ? local_record(r, "xfile-instance", 0, NULL, instance) : 5;
-
-	if (rc && rc != 5)
-		return rc;
-	/* A used checkout can outlive a separately mounted identity directory. */
-	if (!rc) {
-		rc = xp_bootstrap(0);
-		if (rc == 4 && legacy_local)
-			rc = xp_legacy_local();
-		return rc;
-	}
-	return xp_bootstrap(1);
-}
-
-/* Address a worktree by its local absolute path; bind the network identity
- * separately using the locally imported project profile. */
-static int context(struct repository *r, struct xv_ctx *ctx, struct strbuf *store,
-		   struct strbuf *root, int create, int legacy_local)
-{
-	unsigned char digest[32], instance[32];
-	struct xf_sha256_ctx hash;
-	int rc;
-	size_t i;
-
-	if (!r || !r->gitdir || !repo_get_work_tree(r) ||
-	    !strbuf_realpath(root, repo_get_work_tree(r), 0))
-		return 2;
-	rc = device_paths(r, store);
-	if (rc) {
-		if (rc == 4)
-			error("XFile device or vault paths are invalid, overlap the checkout, or conflict with the unlock backend");
-		return rc;
-	}
-	rc = prepare_device(r, legacy_local);
-	if (rc) {
-		if (rc == 4)
-			error("cannot initialize or unlock this account's XFile device in this checkout; check its original state directory and unlock backend");
-		return rc;
-	}
-	if (create && safe_create_leading_directories_no_share(store->buf) < 0)
-		return 7;
-	rc = owned_dir(store->buf, create);
-	if (rc)
-		return rc;
-	strbuf_addstr(store, "/trees");
-	rc = owned_dir(store->buf, create);
-	if (rc)
-		return rc;
-	rc = local_record(r, "xfile-instance", create, NULL, instance);
-	if (rc)
-		return rc;
-	xf_sha256_init(&hash);
-	xf_sha256_update(&hash, instance, sizeof(instance));
-	xf_sha256_update(&hash, root->buf, root->len);
-	xf_sha256_final(&hash, digest);
-	strbuf_addch(store, '/');
-	for (i = 0; i < sizeof(digest); i++)
-		strbuf_addf(store, "%02x", digest[i]);
-	rc = owned_dir(store->buf, create);
-	if (rc)
-		return rc;
-	ctx->store = store->buf;
-	ctx->root = root->buf;
-	rc = xp_wrap(ctx->wrap);
-	if (rc == 4)
-		error("cannot load the unlock material for this checkout's XFile vault");
-	return rc;
-}
-
-static char *item_path(const char *prefix, const char *s, int stored)
-{
-	struct strbuf b = STRBUF_INIT;
-	while (starts_with(s, "./"))
-		s += 2;
-	if (!*s || is_absolute_path(s))
-		return NULL;
-	if (prefix)
-		strbuf_addstr(&b, prefix);
-	strbuf_addstr(&b, s);
-	while (b.len && b.buf[b.len - 1] == '/')
-		strbuf_setlen(&b, b.len - 1);
-	if (stored ? xv_stored_path_ok(b.buf) : xv_path_ok(b.buf))
-		return strbuf_detach(&b, NULL);
-	strbuf_release(&b);
-	return NULL;
-}
-
-static int install_guard(const char *path, char kind, void *arg)
-{
-	return xv_path_ok(path) ? xfile_install_rule(arg, path, kind) : 2;
-}
-
-struct apply_index {
-	struct repository *repo;
-	struct lock_file lock;
-};
-static void release_apply_index(void *data)
-{
-	struct apply_index *apply = data;
-	rollback_lock_file(&apply->lock);
-}
-static int lock_apply_index(const char *path, char kind, void *data)
-{
-	struct apply_index *apply = data;
-	int rc;
-	if (repo_hold_locked_index(apply->repo, &apply->lock, 0) < 0)
-		return 3;
-	if (apply->repo->index)
-		discard_index(apply->repo->index);
-	rc = install_guard(path, kind, apply->repo);
-	if (rc)
-		release_apply_index(apply);
-	return rc;
-}
-
-static int parse_expiry(const char *text, uint64_t *value)
-{
-	char *end;
-	uintmax_t n, mul, now = time(NULL);
-	if (!*text || *text < '1' || *text > '9')
-		return 2;
-	errno = 0;
-	n = strtoumax(text, &end, 10);
-	if (errno || end == text || !*end || end[1] || (*end != 'h' && *end != 'd'))
-		return 2;
-	mul = *end == 'd' ? 86400 : 3600;
-	if (n > (INT64_MAX - now) / mul)
-		return 2;
-	*value = now + n * mul;
-	return 0;
-}
-
-struct options {
-	const char *path, *host, *dir, *file, *to[XV_ACL], *via[XV_ACL];
-	size_t recipients, delegates;
-	uint64_t expires;
-	int dry, local, ttl, available, json, sealed;
-	const char *iface, *connect, *name;
-	int interactive, after_clone, all, code, foreground, stop;
-	int auto_scope;
-	unsigned port, data_port;
-};
-
-/* Keep the port syntax identical for bind and connect. */
-static int port_number(const char *value, unsigned *port)
-{
-	unsigned long parsed;
-	if (!*value || strlen(value) > 5 || strspn(value, "0123456789") != strlen(value))
+/*
+ * The engine owns repository setup, including the caller's subdirectory.
+ * Only use an absolute Git exec directory. Never search the worktree or
+ * PATH for a program that can request device credentials.
+ */
+static int sibling_engine(struct strbuf *path)
+{
+#ifdef __APPLE__
+	char executable[PATH_MAX];
+	uint32_t len = sizeof(executable);
+
+	if (_NSGetExecutablePath(executable, &len) ||
+	    !strbuf_realpath(path, executable, 0))
 		return 0;
-	parsed = strtoul(value, NULL, 10);
-	if (!parsed || parsed > 65535)
+#elif defined(__linux__)
+	if (!strbuf_realpath(path, "/proc/self/exe", 0))
 		return 0;
-	*port = (unsigned)parsed;
-	return 1;
-}
-
-static int parse_args(int argc, const char **argv, struct options *o)
-{
-	const char *op = argv[1];
-	int add = !strcmp(op, "add"), del = !strcmp(op, "del"), list = !strcmp(op, "list");
-	int clone = !strcmp(op, "clone"), invite = !strcmp(op, "invite"), i, end = 0;
-	int link = !strcmp(op, "link");
-	if (!add && !del && !list && !clone && !invite && !link && strcmp(op, "clean"))
-		return 2;
-	for (i = 2; i < argc; i++) {
-		const char *a = argv[i], *v;
-		if (!end && !strcmp(a, "--")) {
-			end = 1;
-			continue;
-		}
-		if (!end && *a == '-') {
-			if (add && !strcmp(a, "--dry-run"))
-				o->dry = 1;
-			else if (add && !strcmp(a, "--local-only"))
-				o->local = 1;
-			else if ((add || link) && skip_prefix(a, "--to=", &v) && *v && o->recipients < XV_ACL)
-				o->to[o->recipients++] = v;
-			else if (add && skip_prefix(a, "--serve-via=", &v) && *v && o->delegates < XV_ACL)
-				o->via[o->delegates++] = v;
-			else if (add && !o->ttl && skip_prefix(a, "--ttl=", &v) && !parse_expiry(v, &o->expires))
-				o->ttl = 1;
-			else if (list && !strcmp(a, "--available"))
-				o->available = 1;
-			else if (list && !strcmp(a, "--json"))
-				o->json = 1;
-			else if (clone && !strcmp(a, "--sealed-only"))
-				o->sealed = 1;
-			else if (clone && !o->host && skip_prefix(a, "--host=", &v) && *v)
-				o->host = v;
-			else if (clone && !strcmp(a, "--interactive"))
-				o->interactive = 1;
-			else if (clone && !strcmp(a, "--after-clone"))
-				o->after_clone = 1;
-			else if (clone && !o->connect && skip_prefix(a, "--connect=", &v) && *v)
-				o->connect = v;
-			else if ((invite || clone) && !strcmp(a, "--code"))
-				o->code = 1;
-			else if ((invite || clone || link) && !o->name && skip_prefix(a, "--name=", &v) && *v)
-				o->name = v;
-			else if ((invite || clone) && !o->iface && skip_prefix(a, "--interface=", &v) && *v)
-				o->iface = v;
-			else if (link && !strcmp(a, "--foreground"))
-				o->foreground = 1;
-			else if (link && !strcmp(a, "--auto"))
-				o->auto_scope = 1;
-			else if (link && !strcmp(a, "--stop"))
-				o->stop = 1;
-			else if ((invite || link || clone) && !strcmp(a, "--all"))
-				o->all = 1;
-			else if (invite && !o->port && skip_prefix(a, "--port=", &v)) {
-				if (!port_number(v, &o->port))
-					return 2;
-			} else if (invite && !o->data_port && skip_prefix(a, "--data-port=", &v)) {
-				if (!port_number(v, &o->data_port))
-					return 2;
-			} else if ((invite || clone || link) && !o->dir && skip_prefix(a, "--dir=", &v) && *v)
-				o->dir = v;
-			else if ((clone || link) && !o->file && skip_prefix(a, "--file=", &v) && *v)
-				o->file = v;
-			else
-				return 2;
-		} else if ((add || del) && !o->path)
-			o->path = a;
-		else
-			return 2;
-	}
-	if (link && o->auto_scope && (o->dir || o->file || o->all || o->stop || o->recipients))
-		return 2;
-	if ((link && o->stop && argc != 3) || ((link || clone) && o->all && (o->dir || o->file || o->connect || o->code || o->iface || o->interactive)))
-		return 2;
-	if (link && (o->recipients > 1 || !!o->file != !!o->recipients))
-		return 2;
-	if (invite && (!!o->all == !!o->dir))
-		return 2;
-	if (clone && ((o->after_clone && !o->interactive) ||
-	    ((o->interactive || o->connect || o->name || o->iface || o->code) && (o->dir || o->file)) ||
-	    (o->connect && o->host)))
-		return 2;
-	return ((add || del) && !o->path) || (o->local && o->recipients) ||
-			       (o->dir && o->file) ?
-		       2 :
-		       0;
-}
-
-#define DATA_PORT 47362
-#define DEFAULT_LISTEN "tcp:0.0.0.0:47362"
-
-struct pairing {
-	struct repository *repo;
-	const struct xv_ctx *ctx;
-	struct xp_profile base;
-	struct xv_item *offers;
-	size_t count, alloc;
-	const char *wanted;
-	char source[XP_ALIAS], advertised[XP_ALIAS];
-	unsigned char origin[32];
-};
-
-static int can_prompt(void)
-{
-	return isatty(STDIN_FILENO) && isatty(STDERR_FILENO) &&
-		git_env_bool("GIT_TERMINAL_PROMPT", 1);
-}
-
-static const char *invite_interface(const struct options *o)
-{
-	return o->iface ? o->iface : getenv("XFILE_INVITE_INTERFACE");
-}
-
-static int project_origin(struct repository *r, unsigned char digest[32])
-{
-	char *url = NULL;
-	if (!r || repo_config_get_string(r, "remote.origin.url", &url) || !url || !*url) {
-		free(url);
-		return 4;
-	}
-	xf_sha256(url, strlen(url), digest);
-	free(url);
-	return 0;
-}
-
-static int collect_directory(const struct xv_item *item, void *data)
-{
-	struct pairing *pair = data;
-	if (item->kind != 'd' || item->received ||
-	    (item->expires && item->expires <= (uint64_t)time(NULL)) ||
-	    (pair->wanted && strcmp(pair->wanted, item->path)))
-		return 0;
-	if (pair->count >= XV_PAIR_MAX) {
-		error("too many directories for one invitation; use --dir");
-		return 2;
-	}
-	ALLOC_GROW(pair->offers, pair->count + 1, pair->alloc);
-	pair->offers[pair->count++] = *item;
-	return 0;
-}
-
-/* Check the binding before a new profile can become visible. A damaged or
- * removed profile cannot replace a workspace already bound to this checkout. */
-static int check_pair(const unsigned char workspace[16], const struct xp_node *remote,
-		       void *opaque)
-{
-	struct pairing *pair = opaque;
-	unsigned char stored[32], expected[32], origin[32];
-	int rc;
-	repo_config_clear(pair->repo);
-	if (project_origin(pair->repo, origin) || memcmp(origin, pair->origin, sizeof(origin)) ||
-	    (*pair->advertised && strcmp(pair->advertised, remote->alias)))
-		return 4;
-	rc = local_record(pair->repo, "xfile-binding", 0, NULL, stored);
-	if (rc != 5 && (rc || !pair->base.pair_existing ||
-			binding_digest(pair->repo, workspace, expected) ||
-			memcmp(stored, expected, sizeof(stored))))
-		return 4;
-	if ((pair->count || pair->base.pair_existing) && memcmp(workspace, pair->base.workspace, 16))
-		return 4;
-	if (!pair->count)
-		memcpy(pair->base.workspace, workspace, 16);
-	return xp_pair_check(&pair->base, remote->alias, remote->pub, remote->endpoint);
-}
-
-static int accept_pair(const unsigned char workspace[16], const struct xp_node *remote,
-		       void *opaque)
-{
-	struct pairing *pair = opaque;
-	int rc = check_pair(workspace, remote, opaque);
-	if (rc)
-		return rc;
-	rc = xp_pair_merge(&pair->base, remote->alias, remote->pub, remote->endpoint);
-	if (!rc)
-		rc = binding(pair->repo, pair->ctx, 1);
-	if (!rc && pair->count)
-		rc = xv_pair_grant(pair->ctx, pair->offers, pair->count, remote->pub);
-	if (!rc)
-		xsnprintf(pair->source, sizeof(pair->source), "%s", remote->alias);
-	return rc;
-}
-
-static int invite(struct repository *r, const struct xv_ctx *ctx, const struct options *o,
-		  const char *dir)
-{
-	struct pairing pair = { .repo = r, .ctx = ctx, .wanted = dir };
-	char listen[XP_ENDPOINT], host[XP_ENDPOINT], port[6];
-	int fd = -1, rc;
-	unsigned data_port;
-	size_t i;
-	rc = project_origin(r, pair.origin);
-	if (rc) {
-		error("set remote.origin.url to the same project URL on both devices");
-		return rc;
-	}
-	rc = xv_list(ctx, NULL, collect_directory, &pair);
-	if (rc)
-		goto out;
-	if (!pair.count) {
-		error("no matching, unexpired, locally published directory; use git xfile add first");
-		rc = 5;
-		goto out;
-	}
-	xsnprintf(listen, sizeof(listen), "tcp:0.0.0.0:%u", o->data_port ? o->data_port : DATA_PORT);
-	rc = xp_pair_prepare(ctx->root, o->name, listen, NULL, &pair.base);
-	if (rc)
-		goto out;
-	if (xp_endpoint(pair.base.listen, host, sizeof(host), port) != 0) {
-		error("interactive invitations require a TCP data listener");
-		rc = 2;
-		goto out;
-	}
-	data_port = (unsigned)strtoul(port, NULL, 10);
-	if ((o->data_port && o->data_port != data_port) ||
-	    (o->name && strcmp(o->name, pair.base.name))) {
-		error("requested name or data port conflicts with this project's existing profile");
-		rc = 3;
-		goto out;
-	}
-	if (data_port == (o->port ? o->port : XI_DEFAULT_INVITE_PORT)) {
-		error("use distinct invitation and data ports");
-		rc = 2;
-		goto out;
-	}
-	fd = xp_socket_open(pair.base.listen, 1);
-	if (fd < 0) {
-		error("cannot bind data listener %s; stop the existing listener or choose an available port", pair.base.listen);
-		rc = 5;
-		goto out;
-	}
-	fprintf(stderr, "Invitation grants the accepted device access to %zu published director%s:\n",
-		pair.count, pair.count == 1 ? "y" : "ies");
-	for (i = 0; i < pair.count; i++) {
-		fputs("  ", stderr);
-		quote_c_style(pair.offers[i].path, NULL, stderr, 0);
-		fputc('\n', stderr);
-	}
-	fprintf(stderr, "Invitation TCP port %u, data TCP port %u.\n",
-		o->port ? o->port : XI_DEFAULT_INVITE_PORT, data_port);
-	rc = xi_offer(invite_interface(o), o->port ? o->port : XI_DEFAULT_INVITE_PORT,
-		      data_port, pair.base.name, pair.base.workspace, pair.origin, !o->code, accept_pair, &pair);
-	if (!rc) {
-		fprintf(stderr, "Paired with %s. Serving authorized content; Ctrl-C to stop.\n", pair.source);
-		rc = xp_serve(ctx, fd);
-	}
-out:
-	if (fd >= 0)
-		close(fd);
-	free(pair.offers);
-	return rc;
-}
-
-/* Probe without opening the vault, allocating an identity, or importing a
- * profile. Plain git clone gets this far only in an interactive terminal. */
-struct origin_discovery {
-	int queried, result;
-};
-
-static void report_discovery_error(void)
-{
-	error("cannot read XFile publisher records from origin; check this checkout's origin configuration, network and noninteractive Git credentials");
-}
-
-static int select_source(const struct options *o, const unsigned char origin[32],
-			 int paired, const struct origin_discovery *discovery,
-			 char endpoint[XP_ENDPOINT], char advertised[XP_ALIAS], int *proceed)
-{
-	struct xi_candidate hosts[XI_MAX];
-	size_t i, displayed = 0, index[XI_MAX], found;
-	char line[48], *end;
-	unsigned long pick;
-	*proceed = 0;
-	if (o->connect) {
-		if (strlen(o->connect) >= XP_ENDPOINT)
-			return 2;
-		xsnprintf(endpoint, XP_ENDPOINT, "%s", o->connect);
-		*proceed = 1;
-		return 0;
-	}
-	found = xi_discover(invite_interface(o), origin, hosts);
-	for (i = 0; i < found; i++) {
-		if (o->host && strcmp(o->host, hosts[i].name))
-			continue;
-		index[displayed++] = i;
-		fprintf(stderr, "%zu  %s  %s (invitation)\n", displayed, hosts[i].name, hosts[i].endpoint);
-	}
-	if (!displayed) {
-		*proceed = paired;
-		if (!paired && !o->after_clone) {
-			if (discovery->queried) {
-				if (discovery->result) {
-					report_discovery_error();
-					return discovery->result;
-				}
-				error("origin has no XFile publisher records and no local invitation was found; run git xfile link on the publishing device for this same origin and keep it online");
-				return 5;
-			}
-			fputs("No matching XFile invitation. Start git xfile invite on the publisher, or use --connect.\n", stderr);
-			return 5;
-		}
-		return 0;
-	}
-	if (paired)
-		fputs("p  Browse previously paired devices\n", stderr);
-	fputs("Select invitation number (Enter to skip): ", stderr);
-	fflush(stderr);
-	if (!fgets(line, sizeof(line), stdin) || !strcmp(line, "\n"))
-		return 0;
-	if (paired && !strcmp(line, "p\n")) {
-		*proceed = 1;
-		return 0;
-	}
-	errno = 0;
-	pick = strtoul(line, &end, 10);
-	if (errno || end == line || strcmp(end, "\n") || !pick || pick > displayed)
-		return 2;
-	xsnprintf(endpoint, XP_ENDPOINT, "%s", hosts[index[pick - 1]].endpoint);
-	xsnprintf(advertised, XP_ALIAS, "%s", hosts[index[pick - 1]].name);
-	*proceed = 1;
-	return 0;
-}
-
-/* Serialize publish and explicit release across processes without holding
- * the general Git index lock during hashing/encryption. A kernel lock has
- * no stale owner after a crash. Receive commits under the vault and index
- * locks; it never needs this publication mutex. */
-static int publication_lock(struct repository *r)
-{
-	char *file = repo_git_path(r, "xfile-publication");
-	struct stat st;
-	int fd = open(file, O_CREAT | O_RDWR | O_NOFOLLOW | O_NONBLOCK | O_CLOEXEC, 0600);
-	free(file);
-	if (fd >= 0 && (fstat(fd, &st) || !S_ISREG(st.st_mode) ||
-			st.st_uid != geteuid() || st.st_nlink != 1 || (st.st_mode & 077) ||
-			flock(fd, LOCK_EX | LOCK_NB))) {
-		close(fd);
-		fd = -1;
-	}
-	return fd;
-}
-
-static int execute(struct repository *r, const struct xv_ctx *ctx, const char *op,
-		   const struct options *o, const char *path)
-{
-	struct lock_file lock = LOCK_INIT;
-	unsigned char acl[XV_ACL][32], via[XV_ACL][32];
-	size_t i;
-	int pubfd, rc = 0;
-	if (!strcmp(op, "invite"))
-		return invite(r, ctx, o, path);
-	if (o->available)
-		return xp_fetch(ctx, NULL, NULL, NULL, 1, o->json, 0, NULL, NULL);
-	if (!strcmp(op, "list")) {
-		struct listing l = { .json = o->json, .jw = JSON_WRITER_INIT };
-		if (l.json)
-			jw_array_begin(&l.jw, 0);
-		rc = xv_list(ctx, NULL, print_item, &l);
-		if (l.json && !rc) {
-			jw_end(&l.jw);
-			puts(l.jw.json.buf);
-		}
-		jw_release(&l.jw);
-		return rc;
-	}
-	if (!strcmp(op, "clean") || !strcmp(op, "del")) {
-		struct xv_summary summary = { 0 };
-		rc = path ? xv_del_report(ctx, path, &summary) : xv_clean_report(ctx, &summary);
-		if (!rc && !path)
-			rc = xp_gc_parts(ctx, 1);
-		if (!rc)
-			printf("withdrew %" PRIu64 " publication(s), removed %" PRIu64
-			       " subscription(s); %" PRIu64 " logical bytes; retained working files and ignore rules\n",
-			       summary.publications, summary.subscriptions, summary.bytes);
-		return rc;
-	}
-	if (!strcmp(op, "clone")) {
-		struct xv_ctx download = *ctx;
-		struct xv_transfer transfer = { .release_guard = release_apply_index };
-		struct apply_index apply = { .repo = r, .lock = LOCK_INIT };
-		if (!o->sealed && (o->file || (o->dir && strchr(o->dir,'/')))) {
-			const char *target = o->file ? o->file : o->dir;
-			if (!xv_path_ok(target)) return 2;
-			rc = xv_can_apply(ctx,target);
-			if (rc) return rc;
-		}
-		rc = xv_begin_transfer(&download, &transfer);
-		if (!rc && o->interactive)
-			return xp_pick_fetch(&download, o->host, o->sealed, lock_apply_index, &apply);
-		if (!rc)
-			rc = xp_fetch(&download, o->host, o->dir, o->file, 0, 0, o->sealed, lock_apply_index, &apply);
-		return rc;
-	}
-	pubfd = publication_lock(r);
-	if (pubfd < 0)
-		return 3;
-	if (repo_hold_locked_index(r, &lock, 0) < 0) {
-		close(pubfd);
-		return 3;
-	}
-	{
-		struct stat st;
-		if (lstat(path, &st) || (!S_ISDIR(st.st_mode) && !S_ISREG(st.st_mode))) {
-			rc = 2;
-			goto out;
-		}
-		if (xfile_tracked(r, path)) {
-			rc = 3;
-			goto out;
-		}
-		if ((o->recipients || o->delegates) && (rc = xp_check_root(ctx->root)))
-			goto out;
-		for (i = 0; i < o->recipients; i++) {
-			size_t j;
-			if ((rc = xp_peer_key(o->to[i], acl[i])))
-				goto out;
-			for (j = 0; j < i; j++)
-				if (!memcmp(acl[i], acl[j], 32)) {
-					rc = 2;
-					goto out;
-				}
-		}
-		for (i = 0; i < o->delegates; i++) {
-			size_t j;
-			if ((rc = xp_peer_key(o->via[i], via[i])))
-				goto out;
-			for (j = 0; j < i; j++)
-				if (!memcmp(via[i], via[j], 32)) {
-					rc = 2;
-					goto out;
-				}
-		}
-		if (!o->dry && (rc = install_guard(path, S_ISDIR(st.st_mode) ? 'd' : 'f', r)))
-			goto out;
-		rollback_lock_file(&lock);
-		rc = xv_add_via(ctx, path, (const unsigned char(*)[32])acl, o->recipients, o->recipients > 0 || o->local,
-				o->expires, o->ttl, o->dry, (const unsigned char(*)[32])via, o->delegates,
-				o->delegates > 0 || o->local);
-		if (!rc && o->dry) {
-			struct xv_summary summary = { 0 };
-			rc = xv_preview(ctx, path, &summary);
-			if (!rc)
-				printf("preview: %" PRIu64 " entries, %" PRIu64 " bytes\n", summary.entries, summary.bytes);
-		}
-	}
-out:
-	rollback_lock_file(&lock);
-	close(pubfd);
-	return rc;
-}
-
-static int path_in_use(const struct xv_item *item, void *arg)
-{
-	return !strcmp(item->path, arg) ? 3 : 0;
-}
-
-static int release_rule(struct repository *r, const struct xv_ctx *ctx, const char *path)
-{
-	struct lock_file lock = LOCK_INIT;
-	int pubfd = publication_lock(r);
-	int rc = 3;
-	if (pubfd < 0)
-		return 3;
-	if (repo_hold_locked_index(r, &lock, 0) >= 0) {
-		rc = xv_list(ctx, NULL, path_in_use, (void *)path);
-		if (!rc)
-			rc = xfile_release_rule(r, path);
-		rollback_lock_file(&lock);
-	}
-	close(pubfd);
-	return rc;
-}
-
-static void audit_keys(struct json_writer *jw, const char *name,
-		       const unsigned char keys[][32], unsigned count)
-{
-	unsigned i;
-	jw_object_inline_begin_array(jw, name);
-	for (i = 0; i < count; i++) {
-		char hex[65];
-		xp_hex(keys[i], 32, hex);
-		jw_array_string(jw, hex);
-	}
-	jw_end(jw);
-}
-
-static int print_event(const struct xv_event *event, void *data)
-{
-	struct listing *list = data;
-	char hex[33];
-	if (!list->json) {
-		printf("%" PRIu64 "\t%" PRIu64 "\t%s\t%s\n", event->sequence,
-		       event->timestamp, event->operation, event->path);
-		return 0;
-	}
-	jw_array_inline_begin_object(&list->jw);
-	jw_object_intmax(&list->jw, "sequence", event->sequence);
-	jw_object_intmax(&list->jw, "timestamp", event->timestamp);
-	jw_object_string(&list->jw, "operation", event->operation);
-	jw_object_string(&list->jw, "path", event->path);
-	xp_hex(event->share, sizeof(event->share), hex);
-	jw_object_string(&list->jw, "share", hex);
-	xp_hex(event->version, sizeof(event->version), hex);
-	jw_object_string(&list->jw, "version", hex);
-	jw_object_intmax(&list->jw, "epoch", event->epoch);
-	jw_object_intmax(&list->jw, "changes", event->changes);
-	audit_keys(&list->jw, "recipients", event->acl, event->recipients);
-	audit_keys(&list->jw, "delegates", event->via, event->delegates);
-	jw_end(&list->jw);
-	return 0;
-}
-
-static int audit_log(const struct xv_ctx *ctx, int json)
-{
-	struct listing list = { .json = json, .jw = JSON_WRITER_INIT };
-	int rc;
-	if (json)
-		jw_array_begin(&list.jw, 0);
-	rc = xv_audit(ctx, print_event, &list);
-	if (json && !rc) {
-		jw_end(&list.jw);
-		puts(list.jw.json.buf);
-	}
-	jw_release(&list.jw);
-	return rc;
-}
-
-static int link_settings(const char *key, const char *value,
-			 const struct config_context *ctx UNUSED, void *data)
-{
-	struct xh_config *cfg = data;
-	if (!strcmp(key, "xfile.linkdirect"))
-		cfg->relay_only = !git_config_bool(key, value);
-	else if (cfg->git_routes && !strcmp(key, "xfile.stun")) {
-		if (!value || !*value || strlen(value) >= sizeof(cfg->stun))
-			die("invalid protected xfile.stun endpoint");
-		xsnprintf(cfg->stun, sizeof(cfg->stun), "%s", value);
-	} else if (cfg->git_routes && !strcmp(key, "xfile.alloweddevice")) {
-		if (!value || cfg->nr_allowed >= ARRAY_SIZE(cfg->allowed) ||
-		    xp_decode_hex(value, cfg->allowed[cfg->nr_allowed], 32))
-			die("invalid protected xfile.allowedDevice public key");
-		cfg->nr_allowed++;
-	}
-	return 0;
-}
-
-/* A command-line recipient may narrow an administrator's admission policy.
- * Resolve aliases only through the profile already paired with this checkout. */
-static int link_recipient(struct xh_config *cfg, const char *root, const char *to)
-{
-	unsigned char key[32];
-	if (xp_decode_hex(to, key, sizeof(key)) &&
-	    (xp_check_root(root) || xp_peer_key(to, key))) {
-		error("unknown recipient: use the full public ID from 'git xfile id' or a paired alias");
-		return 4;
-	}
-	/* Check that the ID can take part in a device handshake. */
-	{
-		unsigned char secret[32], self[32], shared[32];
-		int rc;
-		if (xp_load_secret(secret)) {
-			xf_wipe(secret, sizeof(secret));
-			error("cannot unlock this device's identity to verify the recipient");
-			return 4;
-		}
-		xf_public(self, secret);
-		rc = !memcmp(self, key, sizeof(self)) || xf_x25519(shared, secret, key);
-		xf_wipe(secret, sizeof(secret));
-		xf_wipe(shared, sizeof(shared));
-		if (rc) {
-			error("use the full public ID of a different device");
-			return 4;
-		}
-	}
-	if (cfg->nr_allowed) {
-		size_t i;
-		for (i = 0; i < cfg->nr_allowed; i++)
-			if (!memcmp(cfg->allowed[i], key, sizeof(key)))
-				break;
-		if (i == cfg->nr_allowed) {
-			error("recipient is excluded by xfile.allowedDevice");
-			return 4;
-		}
-	}
-	memcpy(cfg->allowed[0], key, sizeof(key));
-	cfg->nr_allowed = 1;
-	return 0;
-}
-
-static int link_backend(const char *key, const char *value,
-			const struct config_context *context UNUSED, void *data)
-{
-	int *use_coordinator = data;
-	if (!strcmp(key, "xfile.linkbackend")) {
-		if (!value || (strcmp(value, "git") && strcmp(value, "coordinator")))
-			die("xfile.linkBackend must be git or coordinator");
-		*use_coordinator = !strcmp(value, "coordinator");
-	}
+#else
 	return 0;
-}
-
-static int link_binding(struct repository *r, const char *record,
-			const struct xh_config *cfg, int create)
-{
-	unsigned char digest[32], stored[32];
-	int rc = local_record(r, record, 0, NULL, stored);
-	if (!create && rc == 5)
-		return 0;
-	if ((rc && rc != 5) || !cfg || binding_digest(r, cfg->workspace, digest))
-		return 4;
-	return local_record(r, record, create, digest, stored);
-}
-
-static int link_clone(struct repository *r, struct xv_ctx *ctx,
-		      const struct xh_config *cfg, const struct options *o)
-{
-	struct xh_node nodes[XP_MAX_PEERS];
-	struct apply_index apply = { .repo = r, .lock = LOCK_INIT };
-	struct xv_transfer transfer = { .release_guard = release_apply_index };
-	size_t nr = 0;
-	struct xg_remote remote = { .root = cfg->git_root, .url = cfg->git_origin };
-	int rc = cfg->git_routes ?
-		xb_lookup(&remote, cfg, cfg->stun[0] ? cfg->stun : NULL,
-			  nodes, ARRAY_SIZE(nodes), &nr) : xh_list(cfg, nodes, &nr);
-	if (rc)
-		return rc;
-	if (!nr) {
-		if (!o->after_clone)
-			fputs("xfile: no enrolled publisher online for this project\n", stderr);
-		return o->after_clone ? 0 : 5;
-	}
-	rc = xv_begin_transfer(ctx, &transfer);
-	if (!rc)
-		rc = xp_link_clone(ctx, cfg, nodes, nr, o->host, o->dir, o->file, o->all,
-				   o->sealed, lock_apply_index, &apply);
-	if (rc == 5 && cfg->git_routes)
-		fputs("XFile transfer unavailable: check the selected scope and whether either peer can receive TCP. Git origin carries discovery records only.\n", stderr);
-	release_apply_index(&apply);
-	if (cfg->git_routes)
-		for (size_t i = 0; i < nr; i++)
-			xb_clear_node(nodes + i);
-	xf_wipe(nodes, sizeof(nodes));
-	ctx->transfer = NULL;
-	return rc;
-}
-
-static int report_result(int rc)
-{
-	if (rc)
-		fprintf(stderr, "xfile: %s (exit %d)\n",
-			rc >= 1 && rc <= 8 ? reasons[rc] : "operation interrupted", rc);
-	return rc < 0 ? 7 : rc;
+#endif
+	strbuf_setlen(path, strrchr(path->buf, '/') - path->buf);
+	strbuf_addstr(path, "/xfile-engine");
+	return !access(path->buf, X_OK);
+}
+
+static int run_engine(const char *command, const char **argv)
+{
+	const char *dir = git_exec_path();
+	struct strvec args = STRVEC_INIT;
+	struct strbuf sibling = STRBUF_INIT;
+
+	if (!is_absolute_path(dir))
+		return error(_("XFile requires an absolute Git exec path"));
+	if (access(dir, F_OK) && errno == ENOENT && sibling_engine(&sibling))
+		strvec_push(&args, sibling.buf);
+	else
+		strvec_pushf(&args, "%s/xfile-engine", dir);
+	strbuf_release(&sibling);
+	strvec_pushl(&args, XFILE_ENGINE_API, command, NULL);
+	strvec_pushv(&args, argv + 1);
+	execv(args.v[0], (char *const *)args.v);
+	error_errno(_("cannot start XFile engine '%s'"), args.v[0]);
+	strvec_clear(&args);
+	return 5;
 }
 #endif
 
 int cmd_xfile(int argc, const char **argv, const char *prefix, struct repository *repo)
 {
-#ifndef _WIN32
-	struct options o = { 0 };
-	struct xv_ctx ctx = { 0 };
-	struct strbuf store = STRBUF_INIT, root = STRBUF_INIT;
-	char *path = NULL;
-	char endpoint[XP_ENDPOINT] = { 0 };
-	unsigned char origin[32];
-	struct pairing pair = { .repo = repo, .ctx = &ctx };
-	struct origin_discovery discovery = { 0 };
-	struct xh_config hub = { 0 }, git_cfg = { .git_routes = 1 };
-	const struct xh_config *active;
-	int coordinator = 0, enrolled = 0;
-	int rc, clone, inviting, linking, managed = 0, git_link = 0;
-#endif
 	if (argc == 2 && !strcmp(argv[1], "--version")) {
 		puts("git xfile 1.4-dev.7");
 		return 0;
@@ -1121,275 +134,20 @@ int cmd_xfile(int argc, const char **argv, const char *prefix, struct repository
 #ifdef _WIN32
 	return error("native Windows XFile transfers are unavailable; run the XFile-enabled Linux Git in a WSL 2 distribution and its Linux working tree");
 #else
-	rc = parse_args(argc, argv, &o);
-	if (rc)
-		return report_result(rc);
-	clone = !strcmp(argv[1], "clone");
-	inviting = !strcmp(argv[1], "invite");
-	linking = !strcmp(argv[1], "link");
-	if (!o.stop && repo && repo_get_work_tree(repo) && !project_origin(repo, origin)) {
-		unsigned char previous[32];
-		git_protected_config(link_backend, &coordinator);
-		/* A dormant enrollment is irrelevant to Git discovery. When the
-		 * checkout has a coordinator binding, still verify it before use. */
-		if (coordinator || o.after_clone ||
-		    local_record(repo, "xfile-link-binding", 0, NULL, previous) != 5) {
-			rc = xl_project(origin, repo_get_work_tree(repo), &hub);
-			if (rc != 0 && rc != 5) {
-				if (rc == 4)
-					error("cannot read the trusted XFile coordinator enrollment for this checkout");
-				goto out;
-			}
-			enrolled = !rc;
-		}
-		managed = enrolled && (coordinator || o.after_clone);
-		memcpy(git_cfg.workspace, origin, sizeof(git_cfg.workspace));
-		git_cfg.git_root = repo_get_work_tree(repo);
-		if (repo_config_get_string_tmp(repo, "remote.origin.url", &git_cfg.git_origin)) {
-			rc = 4;
-			goto out;
-		}
-		if (managed)
-			git_protected_config(link_settings, &hub);
-		else if (!coordinator && linking)
-			git_link = 1;
-		else if (!coordinator && clone && !o.after_clone && !o.name &&
-			 (!o.file || (xp_check_root(git_cfg.git_root) &&
-			  local_record(repo, "xfile-binding", 0, NULL, previous) == 5)) &&
-			 !o.connect && !o.code && !o.iface) {
-			struct xg_remote r = { .root = git_cfg.git_root, .url = git_cfg.git_origin };
-			unsigned char stored[32];
-			size_t nr = 0;
-			struct xg_ref records[XP_MAX_PEERS];
-			int bound = !local_record(repo, "xfile-git-binding", 0, NULL, stored);
-			int paired = !xp_check_root(git_cfg.git_root);
-			/* A user opening the interactive picker may be upgrading a
-			 * paired checkout. Its old profile must not hide Git offers.
-			 * Keep offline, noninteractive paired retrieval on its original path. */
-			if (o.all || bound || can_prompt() || !paired) {
-				rc = xg_list(&r, "refs/xfile/v6/offers/", records, ARRAY_SIZE(records), &nr);
-				discovery.queried = 1;
-				discovery.result = rc;
-				if (rc && ((o.dir && !paired) || o.file || o.all || bound || !can_prompt())) {
-					report_discovery_error();
-					goto out;
-				}
-				git_link = !rc && nr;
-				if (!git_link && ((o.dir && !paired) || o.file || o.all || bound || !can_prompt())) {
-					error("origin has no XFile publisher records; run git xfile link on the source and keep it online");
-					rc = 5;
-					goto out;
-				}
-			}
-		}
-		if (git_link)
-			git_protected_config(link_settings, &git_cfg);
-	}
-	active = git_link ? &git_cfg : &hub;
-	if (linking && o.file && !git_link) {
-		error("directed file links require Git-origin discovery");
-		rc = 4;
-		goto out;
-	}
-	if ((linking && !o.stop && !managed && !git_link) ||
-	    (clone && o.all && !managed && !git_link)) {
-		error(coordinator ? "no trusted XFile coordinator enrollment for this project" :
-			"this checkout needs an origin for XFile rendezvous");
-		rc = 4;
-		goto out;
-	}
-	if (o.after_clone && managed) {
-		const char *hex = getenv("GIT_XFILE_CLONE_ORIGIN_HASH");
-		unsigned char original[32];
-		if (!can_prompt() || !hex || xp_decode_hex(hex, original, 32) ||
-		    memcmp(original, origin, 32)) {
-			rc = 0;
-			goto out;
-		}
-	}
-	if (inviting && !can_prompt())
-		return report_result(2);
-	if (clone && ((!managed && !git_link) || o.connect || o.code || o.iface || o.name) && !o.dir && !o.file &&
-	    (o.interactive || o.connect || o.name || o.iface || o.code || can_prompt())) {
-		int proceed = 0;
-		int paired = repo && repo_get_work_tree(repo) && !xp_check_root(repo_get_work_tree(repo));
-		if (!can_prompt())
-			return report_result(o.after_clone ? 0 : 2);
-		o.interactive = 1;
-		rc = project_origin(repo, origin);
-		if (rc == 4 && !paired && !o.after_clone)
-			error("no usable remote.origin.url for Git-backed XFile discovery");
-		if (o.after_clone) {
-			unsigned char original[32];
-			const char *hex = getenv("GIT_XFILE_CLONE_ORIGIN_HASH");
-			if (rc || !hex || xp_decode_hex(hex, original, sizeof(original)) ||
-			    memcmp(original, origin, sizeof(origin)))
-				return 0;
-		}
-		if (rc && !o.connect && paired) {
-			/* Legacy profiles can pair worktrees without a Git remote. */
-			proceed = 1;
-			rc = 0;
-		} else if (!rc)
-			rc = select_source(&o, origin, paired, &discovery, endpoint, pair.advertised, &proceed);
-		if (rc || !proceed)
-			return report_result(rc);
-	}
-	if ((inviting || linking) && (o.dir || o.file) &&
-	    !(path = item_path(prefix, o.dir ? o.dir : o.file, 1)))
-		return report_result(2);
-	if (o.path && !(path = item_path(prefix, o.path, !strcmp(argv[1], "del"))))
-		return report_result(2);
-	rc = context(repo, &ctx, &store, &root, strcmp(argv[1], "list") || o.available,
-		     !o.available && !o.recipients && !o.delegates && strcmp(argv[1], "clone"));
-	if (!rc && linking && o.stop) {
-		rc = xl_stop(&ctx);
-		goto out;
-	}
-	if (!rc) {
-		rc = link_binding(repo, "xfile-link-binding", enrolled ? &hub : NULL, 0);
-		if (rc == 4)
-			error("cannot verify this checkout's saved XFile coordinator binding against its enrollment and origin");
-	}
-	if (!rc) {
-		rc = link_binding(repo, "xfile-git-binding", git_cfg.git_origin ? &git_cfg : NULL, 0);
-		if (rc == 4)
-			error("cannot verify this checkout's saved XFile Git binding against its current origin");
-	}
-	if (!rc && linking && o.file)
-		rc = link_recipient(&git_cfg, ctx.root, o.to[0]);
-	if (!rc && (linking || ((managed || git_link) && clone && (!o.file || git_link) &&
-	    !o.connect && !o.code && !o.iface && !o.name))) {
-		rc = binding(repo, &ctx, 0);
-		if (rc == 4)
-			error("cannot verify this checkout's legacy pairing profile and origin against its saved binding");
-		if (!rc)
-			rc = link_binding(repo, git_link ? "xfile-git-binding" : "xfile-link-binding", active, 1);
-		if (!rc && linking)
-			rc = xl_publish(&ctx, active, o.name, path, !!o.file, o.all, o.auto_scope, o.foreground);
-		else if (!rc)
-			rc = link_clone(repo, &ctx, active, &o);
-		goto out;
-	}
-	if (!rc && endpoint[0]) {
-		rc = xp_pair_prepare(ctx.root, o.name, DEFAULT_LISTEN, NULL, &pair.base);
-		if (!rc && o.name && strcmp(o.name, pair.base.name))
-			rc = 3;
-		if (!rc) {
-			memcpy(pair.origin, origin, sizeof(origin));
-			rc = xi_join(endpoint, pair.base.name, origin, !o.code,
-					     check_pair, accept_pair, &pair);
-		}
-		if (!rc)
-			o.host = pair.source;
-	}
-	if (!rc && (o.available || clone || !strcmp(argv[1], "add")))
-		rc = binding(repo, &ctx, o.available || o.recipients || o.delegates || !strcmp(argv[1], "clone"));
-	if (rc == 5 && !strcmp(argv[1], "list") && !o.available) {
-		if (o.json)
-			puts("[]");
-		rc = 0;
-	} else if (!rc)
-		rc = execute(repo, &ctx, argv[1], &o, path);
-out:
-	xf_wipe(&git_cfg, sizeof(git_cfg));
-	free(path);
-	xf_wipe(&hub, sizeof(hub));
-	xf_wipe(ctx.wrap, sizeof(ctx.wrap));
-	strbuf_release(&store);
-	strbuf_release(&root);
-	return report_result(rc);
+	return run_engine("xfile", argv);
 #endif
 }
 
-int cmd_xfile_service(int argc, const char **argv, const char *prefix, struct repository *repo)
+int cmd_xfile_service(int argc, const char **argv, const char *prefix UNUSED,
+		      struct repository *repo UNUSED)
 {
-#ifndef _WIN32
-	struct xv_ctx ctx = { 0 };
-	struct strbuf store = STRBUF_INIT, root = STRBUF_INIT;
-	int rc;
-#endif
 	if (argc < 2 || (argc == 2 && (!strcmp(argv[1], "-h") || !strcmp(argv[1], "--help-all")))) {
 		puts(service_usage);
 		return argc < 2 ? 2 : 0;
 	}
 #ifdef _WIN32
-	(void)prefix;
-	(void)repo;
 	return error("native Windows XFile device services are unavailable; use the XFile-enabled Linux Git in the same WSL 2 distribution as the working tree");
 #else
-	if (!strcmp(argv[1], "hub")) {
-		rc = device_paths(repo, &store);
-		if (!rc)
-			rc = prepare_device(repo, 0);
-		if (!rc)
-			rc = xl_admin(argc - 2, argv + 2, repo ? repo_get_work_tree(repo) : NULL);
-		goto done;
-	}
-	if (argc == 4 && !strcmp(argv[1], "run") && !strcmp(argv[2], "--role=relay") &&
-	    starts_with(argv[3], "--listen="))
-		return report_result(xp_relay_run(argv[3] + 9));
-	if (strcmp(argv[1], "run") && strcmp(argv[1], "gc") &&
-	    strcmp(argv[1], "protect") && strcmp(argv[1], "audit")) {
-		const char *show[] = { "identity", "show" };
-		int ident = argc == 3 && !strcmp(argv[1], "identity") &&
-			(!strcmp(argv[2], "init") || !strcmp(argv[2], "show"));
-		int config = argc == 5 && !strcmp(argv[1], "config") &&
-			(!strcmp(argv[2], "check") || !strcmp(argv[2], "import")) &&
-			!strcmp(argv[3], "--file");
-		int import_key = argc == 3 && !strcmp(argv[1], "keychain") &&
-			!strcmp(argv[2], "import");
-
-		if (!ident && !config && !import_key)
-			return report_result(2);
-		rc = device_paths(repo, &store);
-		if (!rc && !import_key)
-			rc = prepare_device(repo, 0);
-		if (!rc)
-			rc = ident ? xp_service(NULL, ARRAY_SIZE(show), show) :
-				xp_service(NULL, argc - 1, argv + 1);
-		goto done;
-	}
-	if (!strcmp(argv[1], "audit")) {
-		unsigned char instance[32];
-
-		if (!(argc == 2 || (argc == 3 && !strcmp(argv[2], "--json"))) ||
-		    !repo || !repo_get_work_tree(repo))
-			return report_result(2);
-		/* There can be no audit events before the first registration. */
-		rc = local_record(repo, "xfile-instance", 0, NULL, instance);
-		if (!rc)
-			rc = context(repo, &ctx, &store, &root, 0, 1);
-	} else {
-		rc = context(repo, &ctx, &store, &root, 1, strcmp(argv[1], "run"));
-	}
-	if (rc == 5 && !strcmp(argv[1], "audit")) {
-		if (argc == 3)
-			puts("[]");
-		rc = 0;
-		goto done;
-	}
-	if (!rc && !strcmp(argv[1], "run"))
-		rc = binding(repo, &ctx, 1);
-	if (!rc && !strcmp(argv[1], "audit"))
-		rc = audit_log(&ctx, argc == 3);
-	else if (!rc && !strcmp(argv[1], "gc")) {
-		rc = argc == 2 ? xv_gc(&ctx) : 2;
-		if (!rc)
-			rc = xp_gc_parts(&ctx, 0);
-	} else if (!rc && !strcmp(argv[1], "protect")) {
-		char *path = NULL;
-		rc = 2;
-		if (argc == 5 && !strcmp(argv[2], "release") && !strcmp(argv[3], "--") &&
-		    (path = item_path(prefix, argv[4], 1)))
-			rc = release_rule(repo, &ctx, path);
-		free(path);
-	} else if (!rc)
-		rc = xp_service(&ctx, argc - 1, argv + 1);
-done:
-	xf_wipe(ctx.wrap, sizeof(ctx.wrap));
-	strbuf_release(&store);
-	strbuf_release(&root);
-	return report_result(rc);
+	return run_engine("xfile--service", argv);
 #endif
 }
diff --git a/contrib/buildsystems/CMakeLists.txt b/contrib/buildsystems/CMakeLists.txt
index 9415c476ba4e85f7a7ae39f3c2f07ea3778426b6..e35a36b69e8adb5436b10e21b747fde157602ee1 100644
--- a/contrib/buildsystems/CMakeLists.txt
+++ b/contrib/buildsystems/CMakeLists.txt
@@ -1200,6 +1200,7 @@ string(REPLACE "@NO_PTHREADS@" "${NO_PTHREADS}" git_build_options "${git_build_o
 string(REPLACE "@NO_PYTHON@" "${NO_PYTHON}" git_build_options "${git_build_options}")
 string(REPLACE "@NO_REGEX@" "" git_build_options "${git_build_options}")
 string(REPLACE "@NO_UNIX_SOCKETS@" "${NO_UNIX_SOCKETS}" git_build_options "${git_build_options}")
+string(REPLACE "@NO_XFILE_ENGINE@" "1" git_build_options "${git_build_options}")
 string(REPLACE "@PAGER_ENV@" "'${PAGER_ENV}'" git_build_options "${git_build_options}")
 string(REPLACE "@PERL_LOCALEDIR@" "'${LOCALEDIR}'" git_build_options "${git_build_options}")
 string(REPLACE "@PERL_PATH@" "'${PERL_PATH}'" git_build_options "${git_build_options}")
diff --git a/contrib/xfile/unicode/README.md b/contrib/xfile/unicode/README.md
index a8e9880bfd64d7987ad611d0cfe5bfc598d12c4c..21f78dbd809c648ac27ad6cfbf8ba019ee7d5037 100644
--- a/contrib/xfile/unicode/README.md
+++ b/contrib/xfile/unicode/README.md
@@ -9,7 +9,13 @@ The generator checks the hashes of its inputs. To reproduce the tables,
 run the following commands from the repository root.
 
     python3 contrib/xfile/unicode/generate.py /usr/share/unicode /tmp/xfunicode-data.inc
-    cmp /tmp/xfunicode-data.inc xfile/xfunicode-data.inc
+    cmp /tmp/xfunicode-data.inc xfile/protect/xfunicode-data.inc
 
 The ordinary build compiles the checked-in tables. Python is required only
 to regenerate them.
+
+When upgrading Unicode, pin all three new input hashes together, review
+the license, and regenerate the tables. Compare old and new protection
+decisions for existing registrations, including case folds, composed
+and decomposed names, ancestors and component boundaries. A new table
+must not silently stop protecting a previously matching path.
diff --git a/dir.c b/dir.c
index 4f748800b129ffba7fbdd69578346aeee27f6fe2..105040195723a878cabb697b2d03d977ed8d71d9 100644
--- a/dir.c
+++ b/dir.c
@@ -3496,6 +3496,7 @@ int remove_dir_recursively(struct strbuf *path, int flag)
 }
 
 static GIT_PATH_FUNC(git_path_info_exclude, "info/exclude")
+static GIT_PATH_FUNC(git_path_xfile_exclude, "xfile-exclude")
 
 void setup_standard_excludes(struct dir_struct *dir)
 {
@@ -3514,6 +3515,11 @@ void setup_standard_excludes(struct dir_struct *dir)
 		if (!access_or_warn(path, R_OK, 0))
 			add_patterns_from_file_1(dir, path,
 						 dir->untracked ? &dir->internal.ss_info_exclude : NULL);
+
+		/* XFile registrations are private to this worktree. */
+		path = git_path_xfile_exclude();
+		if (!access_or_warn(path, R_OK, 0))
+			add_patterns_from_file(dir, path);
 	}
 }
 
diff --git a/entry.c b/entry.c
index 3080cf9a7646086fae70d621ea49fa7538688e18..c50b187e57379e813d31e87f7a6a1fbff2e23f02 100644
--- a/entry.c
+++ b/entry.c
@@ -1,7 +1,7 @@
 #define USE_THE_REPOSITORY_VARIABLE
 
 #include "git-compat-util.h"
-#include "xfile/protect.h"
+#include "xfile/protect/protect.h"
 #include "odb.h"
 #include "odb/streaming.h"
 #include "dir.h"
diff --git a/git.c b/git.c
index 3a9ebd86f5dba703f9a7feba6bbe1d1792610e82..7847070fc198354f2d541f686163487aea33a9a1 100644
--- a/git.c
+++ b/git.c
@@ -686,8 +686,8 @@ static struct cmd_struct commands[] = {
 #endif
 	{ "worktree", cmd_worktree, RUN_SETUP },
 	{ "write-tree", cmd_write_tree, RUN_SETUP },
-	{ "xfile", cmd_xfile, RUN_SETUP_GENTLY | NO_PARSEOPT },
-	{ "xfile--service", cmd_xfile_service, RUN_SETUP_GENTLY | NO_PARSEOPT },
+	{ "xfile", cmd_xfile, NO_PARSEOPT },
+	{ "xfile--service", cmd_xfile_service, NO_PARSEOPT },
 };
 
 static struct cmd_struct *get_builtin(const char *s)
diff --git a/meson.build b/meson.build
index 3d8596304dcabc83e9e98b8c2e8215475468d5dd..6af16a1c5435f3693c6c97b3ee5dc7aa493160f5 100644
--- a/meson.build
+++ b/meson.build
@@ -579,8 +579,9 @@ libgit_sources = [
   'worktree.c',
   'wrapper.c',
   'write-or-die.c',
-  'xfile/protect.c',
-  'xfile/xfunicode.c',
+  'xfile/protect/path.c',
+  'xfile/protect/protect.c',
+  'xfile/protect/xfunicode.c',
   'ws.c',
   'wt-status.c',
   'xdiff-interface.c',
@@ -601,28 +602,42 @@ libgit_sources += custom_target(
 )
 
 if host_machine.system() != 'windows'
-  libgit_sources += [
-    'xfile/xfaudit.c',
-    'xfile/xfcrypto.c',
-    'xfile/xfkeychain.c',
-    'xfile/xfrange.c',
-    'xfile/xfrate.c',
-    'xfile/xfgrant.c',
-    'xfile/xfhub.c',
-    'xfile/xfinvite.c',
-    'xfile/xflink-config.c',
-    'xfile/xflink-transport.c',
-    'xfile/xflink-service.c',
-    'xfile/xfbulletin.c',
-    'xfile/xfrgit.c',
-    'xfile/xfrnet.c',
-    'xfile/xfrpublish.c',
-    'xfile/xflan.c',
-    'xfile/xfnoise.c',
-    'xfile/xfpeer.c',
-    'xfile/xfprofile.c',
-    'xfile/xfrelay.c',
-    'xfile/xfvault.c',
+  xfile_engine_sources = [
+    'xfile/cli/engine.c',
+    'xfile/cli/options.c',
+    'xfile/core/core.c',
+    'xfile/core/discovery.c',
+    'xfile/core/pairing.c',
+    'xfile/core/session.c',
+    'xfile/core/xflink-config.c',
+    'xfile/core/xflink-service.c',
+    'xfile/crypto/xfcrypto.c',
+    'xfile/crypto/xfnoise.c',
+    'xfile/identity/identity.c',
+    'xfile/identity/xfprofile.c',
+    'xfile/protect/registry.c',
+    'xfile/transport/xfbulletin.c',
+    'xfile/transport/xfgrant.c',
+    'xfile/transport/xfhub.c',
+    'xfile/transport/xfinvite.c',
+    'xfile/transport/xflan.c',
+    'xfile/transport/xflink-transport.c',
+    'xfile/transport/xfpeer.c',
+    'xfile/transport/xfrange.c',
+    'xfile/transport/xfrate.c',
+    'xfile/transport/xfrelay.c',
+    'xfile/transport/xfturn.c',
+    'xfile/transport/xfrgit.c',
+    'xfile/transport/xfrnet.c',
+    'xfile/transport/xfrpublish.c',
+    'xfile/vault/apply.c',
+    'xfile/vault/gc.c',
+    'xfile/vault/parts.c',
+    'xfile/vault/recovery.c',
+    'xfile/vault/snapshot.c',
+    'xfile/vault/stream.c',
+    'xfile/vault/xfaudit.c',
+    'xfile/vault/xfvault.c',
   ]
 endif
 
@@ -1618,7 +1633,7 @@ sha1_backend = get_option('sha1_backend')
 sha1_unsafe_backend = get_option('sha1_unsafe_backend')
 sha256_backend = get_option('sha256_backend')
 
-security_framework = dependency('Security', required: host_machine.system() == 'darwin' or 'CommonCrypto' in [https_backend, sha1_backend, sha1_unsafe_backend])
+security_framework = dependency('Security', required: 'CommonCrypto' in [https_backend, sha1_backend, sha1_unsafe_backend])
 core_foundation_framework = dependency('CoreFoundation', required: security_framework.found())
 if https_backend == 'auto' and security_framework.found()
   https_backend = 'CommonCrypto'
@@ -1634,10 +1649,6 @@ if https_backend == 'auto' and openssl.found()
   https_backend = 'openssl'
 endif
 
-if host_machine.system() == 'darwin' and https_backend != 'CommonCrypto'
-  libgit_dependencies += [security_framework, core_foundation_framework]
-endif
-
 if https_backend == 'CommonCrypto'
   libgit_dependencies += security_framework
   libgit_dependencies += core_foundation_framework
@@ -1922,6 +1933,43 @@ git_builtin = executable('git',
 )
 bin_wrappers += git_builtin
 
+if host_machine.system() != 'windows' and get_option('xfile_engine')
+  build_options_config.set('NO_XFILE_ENGINE', '')
+  xfile_dependencies = [libgit_commonmain]
+  if get_option('xfile_openssl')
+    xfile_dependencies += dependency('libcrypto', version: '>=3.0')
+    xfile_engine_sources += ['xfile/crypto/xfopenssl.c']
+  else
+    xfile_engine_sources += ['xfile/crypto/xfportable.c']
+  endif
+  xfile_core_test_sources = ['xfile/tests/core.c']
+  xfile_stream_test_sources = ['xfile/tests/stream.c']
+  foreach source : xfile_engine_sources
+    if source.startswith('xfile/vault/') or source.startswith('xfile/crypto/')
+      xfile_stream_test_sources += [source]
+      xfile_core_test_sources += [source]
+    elif source.startswith('xfile/identity/') or source in ['xfile/core/core.c', 'xfile/protect/registry.c']
+      xfile_core_test_sources += [source]
+    endif
+  endforeach
+  test_dependencies += executable('test-xfile-core',
+    sources: xfile_core_test_sources,
+    dependencies: xfile_dependencies,
+  )
+  test_dependencies += executable('test-xfile-stream',
+    sources: xfile_stream_test_sources,
+    dependencies: xfile_dependencies,
+  )
+  test_dependencies += executable('xfile-engine',
+    sources: xfile_engine_sources,
+    dependencies: xfile_dependencies,
+    install: true,
+    install_dir: git_exec_path,
+  )
+else
+  build_options_config.set('NO_XFILE_ENGINE', '1')
+endif
+
 test_dependencies += executable('git-daemon',
   sources: 'daemon.c',
   dependencies: [libgit_commonmain],
diff --git a/meson_options.txt b/meson_options.txt
index 5fecb97dafc49b52ce293670c0709339b6cb4dfb..d8f6585b0ec5d84f4a4b887c535b911ffd9c9046 100644
--- a/meson_options.txt
+++ b/meson_options.txt
@@ -139,3 +139,8 @@ option('fuzzers', type: 'boolean', value: false,
   description: 'Enable building fuzzers.')
 option('fuzzers_link_args', type: 'array', value: [],
   description: 'Linker arguments used to link fuzzers. Use -fsanitize=fuzzer for fuzzing.')
+
+option('xfile_engine', type: 'boolean', value: true,
+  description: 'Build the optional XFile device process on supported platforms')
+option('xfile_openssl', type: 'boolean', value: false,
+  description: 'Use OpenSSL 3 for XFile ChaCha20-Poly1305')
diff --git a/read-cache.c b/read-cache.c
index 61b532b44c081bed8cbef76599d96013a1685aee..a3e4c788bc73d2832adb8453f7efa7a5c406b6cc 100644
--- a/read-cache.c
+++ b/read-cache.c
@@ -8,7 +8,7 @@
 #define DISABLE_SIGN_COMPARE_WARNINGS
 
 #include "git-compat-util.h"
-#include "xfile/protect.h"
+#include "xfile/protect/protect.h"
 #include "config.h"
 #include "convert.h"
 #include "date.h"
diff --git a/repository.c b/repository.c
index 47e0a59cad55302c5b088e7e9209dfb210642710..5137339a551bc1cab0657e8d0a59bd5f91312bc8 100644
--- a/repository.c
+++ b/repository.c
@@ -18,6 +18,7 @@
 #include "trace2.h"
 #include "promisor-remote.h"
 #include "refs.h"
+#include "xfile/protect/protect.h"
 
 /*
  * We do not define `USE_THE_REPOSITORY_VARIABLE` in this file because we do
@@ -385,6 +386,7 @@ void repo_clear(struct repository *repo)
 	struct hashmap_iter iter;
 	struct strmap_entry *e;
 
+	xfile_clear_rules(repo);
 	free(repo->gitdir);
 	free(repo->commondir);
 	free(repo->prefix);
@@ -484,7 +486,14 @@ int repo_hold_locked_index(struct repository *repo,
 			   struct lock_file *lf,
 			   int flags)
 {
+	int fd;
+
 	if (!repo->index_file)
 		BUG("the repo hasn't been setup");
-	return repo_hold_lock_file_for_update(repo, lf, repo->index_file, flags);
+	fd = repo_hold_lock_file_for_update(repo, lf, repo->index_file, flags);
+	/* Registration and release take this lock too. Never carry rules
+	 * read before acquisition into a new index transaction. */
+	if (fd >= 0)
+		xfile_clear_rules(repo);
+	return fd;
 }
diff --git a/repository.h b/repository.h
index efbd8b1f8b6c8c8de0d500a806a69114da8623e4..d473207bee29ca06f682bef0b95a17c45d8b401e 100644
--- a/repository.h
+++ b/repository.h
@@ -164,6 +164,9 @@ struct repository {
 	 */
 	struct index_state *index;
 
+	/* Per-worktree protection snapshot, owned by this repository. */
+	struct xfile_rules *xfile_rules;
+
 	/* Repository's remotes and associated structures. */
 	struct remote_state *remote_state;
 
diff --git a/t/meson.build b/t/meson.build
index 08b7612099f7ecd31e6eca6d1e494392e4d302a9..73a3bb863e5e1f7803487975a48a3f977e00ee44 100644
--- a/t/meson.build
+++ b/t/meson.build
@@ -958,6 +958,9 @@ integration_tests = [
   't7527-builtin-fsmonitor.sh',
   't7528-signed-commit-ssh.sh',
   't7529-xfile.sh',
+  't7530-xfile-peer.sh',
+  't7531-xfile-protect.sh',
+  't7532-xfile-modules.sh',
   't7600-merge.sh',
   't7601-merge-pull-config.sh',
   't7602-merge-octopus-many.sh',
diff --git a/t/t1092-sparse-checkout-compatibility.sh b/t/t1092-sparse-checkout-compatibility.sh
index 5d81ec54c23923570eeb57e26c5df48e2339a0f4..1ebc66fabd2cf01dc80acbcb514cb87842b6651d 100755
--- a/t/t1092-sparse-checkout-compatibility.sh
+++ b/t/t1092-sparse-checkout-compatibility.sh
@@ -146,6 +146,11 @@ test_expect_success 'setup template repositories' '
 	cp -r initial-repo sparse-checkout.template &&
 	cp -r initial-repo sparse-index.template &&
 
+	# The copies can have different stat data from the original index.
+	# Refresh it before sparse-checkout decides which files it can remove.
+	git -C sparse-checkout.template update-index --refresh &&
+	git -C sparse-index.template update-index --refresh &&
+
 	# initialize sparse-checkout definitions
 	git -C sparse-checkout.template sparse-checkout init --cone &&
 	git -C sparse-checkout.template sparse-checkout set deep &&
diff --git a/t/t7529-xfile.sh b/t/t7529-xfile.sh
index 32748c435878d1b36fcaafaf44fe27470ee19228..d9e04d666516c1ed3b5124e1173573cecd17bec4 100755
--- a/t/t7529-xfile.sh
+++ b/t/t7529-xfile.sh
@@ -4,24 +4,51 @@ test_description='native XFile registrations, Git isolation and working tree pro
 
 . ./test-lib.sh
 
-# HOME points at the trash directory, but on macOS it does not isolate the
-# login Keychain. This ordinary regression must only create local fixtures.
-sane_unset XFILE_HOME XFILE_UNLOCK_FILE XFILE_VAULT_DIR
-XFILE_UNLOCK_BACKEND=file
-export XFILE_UNLOCK_BACKEND
+sane_unset XFILE_HOME XFILE_UNLOCK_FILE XFILE_VAULT_DIR XFILE_UNLOCK_BACKEND
 
 test_expect_success 'quick help shows both sides and advanced options are discoverable' '
 	git xfile -h >quick &&
 	test_grep "git xfile add xfdoc" quick &&
 	test_grep "git xfile link " quick &&
+	test_grep "git xfile link --file=model.step$" quick &&
+	test_grep "Compare both fingerprints" quick &&
+	test_grep "git xfile list --available" quick &&
+	test_grep "git xfile clone --host=alpha --file=model.step" quick &&
 	test_grep "git xfile clone " quick &&
-	test_grep "git xfile link --file=" quick &&
+	test_grep "git xfile link --file=model.step --to=beta" quick &&
 	test_grep "git xfile --help-all" quick &&
 	git xfile --help-all >options &&
 	test_grep -- "--serve-via=" options &&
 	test_grep -- "--sealed-only" options
 '
 
+if test -n "$NO_XFILE_ENGINE"
+then
+	test_expect_success !MINGW 'missing engine only disables device commands' '
+		mkdir no-engine &&
+		test_expect_code 5 env GIT_EXEC_PATH="$PWD/no-engine" git xfile list &&
+		git status --porcelain
+	'
+	test_done
+fi
+
+test_expect_success !MINGW 'first link never pairs without terminal consent' '
+	test_create_repo unopened &&
+	(
+		HOME="$TRASH_DIRECTORY/new-home" &&
+		GIT_TERMINAL_PROMPT=0 &&
+		export HOME GIT_TERMINAL_PROMPT &&
+		mkdir -m 700 "$HOME" &&
+		test_expect_code 2 git -C unopened xfile link 2>err &&
+		test_grep "terminal" err &&
+		test_expect_code 2 git -C unopened xfile link --file=model.step &&
+		test_expect_code 2 git -C unopened -c xfile.linkBackend=git \
+			xfile link --file=model.step &&
+		test_path_is_missing unopened/.git/xfile-instance &&
+		test_dir_is_empty "$HOME"
+	)
+'
+
 test_expect_success !MINGW 'builtin dispatch and first local listing' '
 	git --list-cmds=builtins >builtins &&
 	test_grep "^xfile$" builtins &&
@@ -34,6 +61,62 @@ test_expect_success !MINGW 'builtin dispatch and first local listing' '
 	test_path_is_file xfile-home/.xfile-device-unlock
 '
 
+test_expect_success !MINGW 'default unlock persists without a system credential store' '
+	(
+		HOME="$TRASH_DIRECTORY/xfile-home" &&
+		export HOME &&
+		key="$HOME/.xfile-device-unlock" &&
+		state="$HOME/.local/state/git-xfile" &&
+		test "$(test_file_size "$key")" = 32 &&
+		test_path_is_missing "$state/keychain-id" &&
+		git -C r xfile id >first &&
+		mv "$key" saved-key &&
+		test_expect_code 4 git -C r xfile id &&
+		test_path_is_missing "$key" &&
+		mv saved-key "$key" &&
+		git -C r xfile id >again &&
+		test_cmp first again
+	)
+'
+
+test_expect_success POSIXPERM 'reject an unsafe or incorrect unlock file without replacing it' '
+	(
+		HOME="$TRASH_DIRECTORY/permissions" &&
+		export HOME &&
+		mkdir -m 700 "$HOME" &&
+		git -C r xfile id >original &&
+		key="$HOME/.xfile-device-unlock" &&
+		chmod 0644 "$key" &&
+		test_expect_code 4 git -C r xfile id &&
+		chmod 0600 "$key" &&
+		mv "$key" correct &&
+		(umask 077 && test-tool genrandom wrong 32 >"$key") &&
+		test_expect_code 4 git -C r xfile id &&
+		mv correct "$key" &&
+		git -C r xfile id >recovered &&
+		test_cmp original recovered
+	)
+'
+
+test_expect_success !MINGW 'do not replace a legacy enrollment or select another backend' '
+	(
+		HOME="$TRASH_DIRECTORY/legacy-home" &&
+		export HOME &&
+		mkdir -m 700 "$HOME" &&
+		test_expect_code 4 env XFILE_UNLOCK_BACKEND=keychain git -C r xfile id 2>err &&
+		test_grep "only file unlock" err &&
+		test_dir_is_empty "$HOME" &&
+		XFILE_HOME="$HOME/device" &&
+		export XFILE_HOME &&
+		mkdir -m 700 "$XFILE_HOME" &&
+		(umask 077 && test-tool genrandom old 16 >"$XFILE_HOME/keychain-id") &&
+		test_expect_code 4 git -C r xfile id &&
+		test_path_is_missing "$HOME/.xfile-device-unlock" &&
+		test_path_is_missing "$XFILE_HOME/identity" &&
+		test_path_is_file "$XFILE_HOME/keychain-id"
+	)
+'
+
 test_expect_success !MINGW 'private local entry does not affect any Git ref or object' '
 	XFILE_HOME="$TRASH_DIRECTORY/device" &&
 	XFILE_UNLOCK_FILE="$TRASH_DIRECTORY/key" &&
@@ -58,11 +141,24 @@ test_expect_success !MINGW 'ignored stash and alternate index cannot store a pri
 	echo "my [part].step" >candidate &&
 	git -C r hash-object --stdin <"r/my [part].step" >private-id &&
 	test_must_fail git -C r update-index --add -- "my [part].step" &&
+	test_must_fail env GIT_INDEX_FILE="$PWD/alternate" \
+		git -C r add -f -- "my [part].step" &&
+	test_path_is_missing alternate &&
 	test_must_fail git -C r stash push --all &&
 	test_must_fail git -C r cat-file -e "$(cat private-id)" &&
 	test_path_is_file "r/my [part].step"
 '
 
+test_expect_success !MINGW 'clean preview refuses the same mixed batch as execution' '
+	touch r/also-untracked &&
+	test_must_fail git -C r clean -ndx >preview 2>err &&
+	test_must_be_empty preview &&
+	test_grep "XFile-protected" err &&
+	test_must_fail git -C r clean -ndX &&
+	test_path_is_file r/also-untracked &&
+	test_path_is_file "r/my [part].step"
+'
+
 test_expect_success !MINGW 'protected paths survive clean even after withdrawal' '
 	touch r/also-untracked &&
 	test_must_fail git -C r clean -fdx &&
@@ -81,17 +177,26 @@ test_expect_success !MINGW 'checkout and hard reset preflight the entire tree' '
 		git checkout -b legacy &&
 		mkdir -p cad &&
 		echo archive >cad/one &&
-		git add cad/one &&
+		echo archive >aaa &&
+		git add aaa cad/one &&
 		git commit -m legacy &&
 		git checkout - &&
 		mkdir -p cad &&
 		echo local-secret >cad/one &&
 		git xfile add -- cad &&
 		git rev-parse HEAD >../before-head &&
+		git ls-files --stage >../before-index &&
 		test_must_fail git checkout legacy &&
+		test_must_fail git switch --discard-changes legacy &&
+		test_must_fail git restore --source=legacy -- aaa cad &&
+		test_must_fail git checkout legacy -- aaa cad &&
+		test_must_fail git merge --ff-only legacy &&
 		test_must_fail git reset --hard legacy &&
 		git rev-parse HEAD >../after-head &&
 		test_cmp ../before-head ../after-head &&
+		git ls-files --stage >../after-index &&
+		test_cmp ../before-index ../after-index &&
+		test_path_is_missing aaa &&
 		echo local-secret >../expected-content &&
 		test_cmp ../expected-content cad/one
 	)
@@ -101,9 +206,11 @@ test_expect_success !MINGW 'linked worktree registrations retain separate owners
 	git -C r worktree add --detach ../linked HEAD &&
 	mkdir -p linked/cad &&
 	echo linked >linked/cad/one &&
+	test_expect_code 1 git -C linked check-ignore cad/one &&
 	git -C linked xfile add -- cad &&
 	git -C linked xfile del -- cad &&
 	git -C linked xfile--service protect release -- cad &&
+	test_expect_code 1 git -C linked check-ignore cad/one &&
 	git -C r check-ignore -- cad/one &&
 	test_must_fail git -C r add -f -- cad/one &&
 	git -C r xfile clean &&
@@ -145,4 +252,135 @@ test_expect_success !MINGW 'private audit describes a publication and withdrawal
 	test_must_fail git -C r xfile--service audit --invalid
 '
 
+test_expect_success !MINGW 'preview, index contention and release preserve local state' '
+	test_create_repo lifecycle &&
+	echo one >lifecycle/part &&
+	git -C lifecycle xfile add --dry-run -- part >preview &&
+	test_grep "1 entries, 4 bytes" preview &&
+	test_expect_code 1 git -C lifecycle check-ignore part &&
+	>lifecycle/.git/index.lock &&
+	test_expect_code 3 git -C lifecycle xfile add -- part &&
+	test_path_is_file lifecycle/.git/index.lock &&
+	rm lifecycle/.git/index.lock &&
+	git -C lifecycle xfile add --local-only -- part &&
+	echo two >lifecycle/part &&
+	git -C lifecycle xfile add -- part &&
+	test_expect_code 3 git -C lifecycle xfile--service protect release -- part &&
+	git -C lifecycle xfile del -- part &&
+	git -C lifecycle xfile--service protect release -- part &&
+	echo two >expect &&
+	test_cmp expect lifecycle/part &&
+	git -C lifecycle clean -ndx >preview &&
+	test_grep "Would remove part" preview
+'
+
+test_expect_success !MINGW 'local-only excludes recipients and delegates' '
+	test_expect_code 2 git -C lifecycle xfile add --local-only --serve-via=peer -- part &&
+	test_expect_code 2 git -C lifecycle xfile add --local-only --to=peer -- part
+'
+
+test_expect_success !MINGW 'directory links require protected device authorization' '
+	git init --bare upstream &&
+	git clone upstream scoped &&
+	mkdir scoped/private &&
+	echo internal >scoped/private/one &&
+	git -C scoped xfile add --local-only -- private &&
+	key=0123456789abcdef0123456789abcdef0123456789abcdef0123456789abcdef &&
+	git -C scoped config xfile.allowedDevice "$key" &&
+	test_expect_code 4 git -C scoped -c xfile.linkBackend=git xfile link --all 2>err &&
+	test_grep "xfile.allowedDevice" err &&
+	git -C upstream for-each-ref >refs &&
+	test_must_be_empty refs
+'
+
+test_expect_success !MINGW 'broad selection skips a refreshed private directory' '
+	git -C scoped xfile add -- private &&
+	test_expect_code 5 git -C scoped -c xfile.linkBackend=git -c xfile.allowedDevice="$key" xfile link --all &&
+	test_expect_code 5 git -C scoped -c xfile.linkBackend=git -c xfile.allowedDevice="$key" xfile link --auto &&
+	git -C upstream for-each-ref >refs &&
+	test_must_be_empty refs
+'
+
+test_expect_success !MINGW 'a damaged binding fails closed and can be retried' '
+	echo broken >scoped/.git/xfile-git-binding &&
+	test_expect_code 4 git -C scoped xfile list --json >out &&
+	test_must_be_empty out &&
+	rm scoped/.git/xfile-git-binding &&
+	git -C scoped xfile list --json >out &&
+	test_grep private out
+'
+
+test_expect_success !MINGW 'refresh migrates a legacy exclusion and preserves user patterns' '
+	test_create_repo migrate &&
+	echo user-rule >>migrate/.git/info/exclude &&
+	cp migrate/.git/info/exclude saved &&
+	echo secret >migrate/record &&
+	git -C migrate xfile add -- record &&
+	cat migrate/.git/xfile-exclude >>migrate/.git/info/exclude &&
+	rm migrate/.git/xfile-exclude &&
+	git -C migrate xfile add -- record &&
+	test_cmp saved migrate/.git/info/exclude &&
+	git -C migrate check-ignore record &&
+	git -C migrate xfile del -- record &&
+	>migrate/.git/index.lock &&
+	test_expect_code 3 git -C migrate xfile--service protect release -- record &&
+	rm migrate/.git/index.lock &&
+	test_must_fail git -C migrate add -f record &&
+	git -C migrate xfile--service protect release -- record &&
+	git -C migrate xfile--service protect release -- record &&
+	test_cmp saved migrate/.git/info/exclude
+'
+
+test_expect_success !MINGW 'malformed complete records cannot authorize writes or be silently repaired' '
+	test_create_repo malformed &&
+	echo secret >malformed/secret &&
+	for bad in ../secret /secret a//b .git/config a/./b a/ ""
+	do
+		printf "valid\\n%s\\n" "$bad" >before &&
+		cp before malformed/.git/xfile-protected &&
+		test_must_fail git -C malformed add -f secret &&
+		test_must_fail git -C malformed clean -fdx &&
+		test_must_fail git -C malformed xfile add -- secret &&
+		test_cmp before malformed/.git/xfile-protected &&
+		test_path_is_file malformed/secret || return 1
+	done
+'
+
+test_expect_success !MINGW 'reject invalid service requests before opening a vault' '
+	test_create_repo unused &&
+	test_expect_code 2 git -C unused xfile--service gc --bad &&
+	test_expect_code 2 git -C unused xfile--service protect release &&
+	test_expect_code 2 git -C unused xfile--service run --role=unknown &&
+	test_path_is_missing unused/.git/xfile-instance &&
+	test_path_is_missing unused/.git/xfile-binding
+'
+
+test_expect_success !MINGW 'a truncated registry cannot authorize staging or cleaning' '
+	printf broken >migrate/.git/xfile-protected &&
+	test_must_fail git -C migrate add -f record &&
+	test_must_fail git -C migrate clean -fdx &&
+	test_path_is_file migrate/record
+'
+
+test_expect_success !MINGW 'repository configuration cannot enable origin discovery' '
+	git -C scoped config xfile.linkBackend git &&
+	test_expect_code 2 git -C scoped xfile link --all 2>err &&
+	test_grep "direct link" err &&
+	test_must_fail git -C scoped xfile clone --dir=private 2>err &&
+	test_grep ! "publisher records" err &&
+	git -C upstream for-each-ref >refs &&
+	test_must_be_empty refs
+'
+
+test_expect_success !MINGW 'ordinary clone never starts a device operation' '
+	test_create_repo source &&
+	test_commit -C source tracked &&
+	GIT_TRACE2_EVENT="$PWD/clone.trace" git clone source target &&
+	test_grep ! "xfile-engine" clone.trace &&
+	test_grep ! "\"xfile\",\"clone\"" clone.trace &&
+	test_path_is_missing target/.git/xfile-instance &&
+	test_must_fail git -C target -c xfile.linkBackend=git xfile clone --dir=CAD 2>err &&
+	test_grep "origin has no XFile publisher records" err
+'
+
 test_done
diff --git a/t/t7530-xfile-peer.sh b/t/t7530-xfile-peer.sh
new file mode 100755
index 0000000000000000000000000000000000000000..54227603f601a9a192c9b68756811bb3abf6e11e
--- /dev/null
+++ b/t/t7530-xfile-peer.sh
@@ -0,0 +1,227 @@
+#!/bin/sh
+
+test_description='XFile direct grants to one of two paired devices'
+
+. ./test-lib.sh
+
+if test -n "$NO_XFILE_ENGINE"
+then
+	skip_all='XFile engine disabled at build time'
+	test_done
+fi
+
+# Use a loopback port only on a builder that explicitly permits listeners.
+if test_have_prereq MINGW || ! test_bool_env GIT_TEST_XFILE_TCP false
+then
+	skip_all='set GIT_TEST_XFILE_TCP=true on a builder with loopback TCP'
+	test_done
+fi
+
+. "$TEST_DIRECTORY"/../xfile/tests/lib-peer.sh
+
+test_set_port XFILE_TEST_PORT
+XFILE_DEPUTY_PORT=${XFILE_DEPUTY_PORT:-29821}
+test_set_port XFILE_DEPUTY_PORT
+sane_unset XFILE_HOME XFILE_UNLOCK_FILE XFILE_VAULT_DIR XFILE_UNLOCK_BACKEND
+
+test_expect_success 'three independent identities use a local origin' '
+	git init --bare origin &&
+	for peer in alpha beta third
+	do
+		mkdir -m 700 "$peer" &&
+		git init "$peer/project" &&
+		device "$peer" remote add origin "$PWD/origin" &&
+		device "$peer" config xfile.linkBackend git &&
+		device "$peer" xfile id >"$peer/id" ||
+		return 1
+	done &&
+	profile alpha "$XFILE_TEST_PORT" beta third &&
+	profile beta "$XFILE_DEPUTY_PORT" alpha &&
+	profile third 29822 alpha &&
+	inventory >before
+'
+
+test_expect_success 'one pinned file, sealed fetch and rejection of another paired peer' '
+	echo private >alpha/project/model.step &&
+	mkdir alpha/project/cad &&
+	echo note >alpha/project/cad/note &&
+	device alpha xfile add --local-only -- model.step &&
+	device alpha xfile add --local-only -- cad &&
+	expected=model.step &&
+	start_link --file=model.step &&
+	test_grep ! cad offered &&
+	test_must_fail env HOME="$TRASH_DIRECTORY/third" git -C third/project \
+		xfile clone --host=alpha --file=model.step &&
+	test_path_is_missing third/project/model.step &&
+	device beta xfile clone --host=alpha --file=model.step --sealed-only &&
+	test_path_is_missing beta/project/model.step &&
+	device beta xfile clone --host=alpha --file=model.step &&
+	test_cmp alpha/project/model.step beta/project/model.step &&
+	if test_have_prereq PTHREADS
+	then
+		test_grep -F "[beta] model.step" alpha.err &&
+		test_grep "saved encrypted snapshot only" alpha.err &&
+		test_grep "Checking cached snapshot" alpha.err &&
+		test_grep "ready in worktree" alpha.err &&
+		test_grep ! third alpha.err
+	fi &&
+	echo changed >alpha/project/model.step &&
+	device alpha xfile add --local-only -- model.step &&
+	device beta xfile list --available --json >updated &&
+	test_grep ! model.step updated
+'
+
+test_expect_success 'directory grant, withdrawal and unchanged Git inventory' '
+	expected=cad &&
+	start_link --dir=cad &&
+	test_grep ! model.step offered &&
+	device beta xfile clone --dir=cad --host=alpha &&
+	test_cmp alpha/project/cad/note beta/project/cad/note &&
+	device alpha xfile del -- cad &&
+	device beta xfile list --available --json >updated &&
+	test_grep ! cad updated &&
+	inventory >after &&
+	test_cmp before after
+'
+
+test_expect_success PTHREADS 'link reports verified blocks only for a selected directory' '
+	mkdir -p alpha/project/design/md &&
+	test-tool genrandom progress 9437184 >alpha/project/design/md/draft &&
+	device alpha xfile add --local-only -- design/md &&
+	expected=design/md &&
+	start_link --dir=design/md &&
+	test_grep ! "Receiving" alpha.err &&
+	device beta xfile clone --host=alpha --dir=design/md &&
+	test_cmp alpha/project/design/md/draft beta/project/design/md/draft &&
+	test_grep -F "[beta] design/md" alpha.err &&
+	test_grep "100%.*Awaiting confirmation" alpha.err &&
+	test_grep "ready in worktree" alpha.err &&
+	echo local >beta/project/design/md/draft &&
+	echo changed >alpha/project/design/md/draft &&
+	device alpha xfile add --local-only -- design/md
+'
+
+test_expect_success PTHREADS 'link reports the receiver conflict without reporting success' '
+	expected=design/md &&
+	start_link --dir=design/md &&
+	test_expect_code 3 env HOME="$TRASH_DIRECTORY/beta" git -C beta/project \
+		xfile clone --host=alpha --dir=design/md &&
+	test_grep "design/md.*conflict" alpha.err &&
+	test_grep ! "ready in worktree" alpha.err &&
+	test_grep local beta/project/design/md/draft
+'
+
+test_expect_success 'delegated access needs both owner grants and ends on withdrawal' '
+	profile beta "$XFILE_DEPUTY_PORT" alpha third &&
+	profile third 29822 alpha beta &&
+	echo confidential >alpha/project/delegated &&
+	test_expect_code 2 env HOME="$TRASH_DIRECTORY/alpha" git -C alpha/project \
+		xfile add --to=third --serve-via=beta -- delegated &&
+	device alpha xfile add --to=beta --to=third --serve-via=beta --ttl=1h -- delegated &&
+	start_server alpha beta delegated xfile--service run --role=peer &&
+	device beta xfile clone --host=alpha --file=delegated --sealed-only &&
+	test_path_is_missing beta/project/delegated &&
+	start_server beta third beta xfile--service run --role=peer &&
+	device third xfile clone --host=beta --file=delegated &&
+	test_cmp alpha/project/delegated third/project/delegated &&
+	device alpha xfile add --local-only -- delegated &&
+	test_expect_code 5 env HOME="$TRASH_DIRECTORY/third" git -C third/project \
+		xfile clone --host=beta --file=delegated &&
+	test_cmp alpha/project/delegated third/project/delegated &&
+	inventory >after &&
+	test_cmp before after
+'
+
+test_lazy_prereq XFILE_PYTHON '
+	python3 -c "import socket, hashlib"
+'
+
+test_expect_success XFILE_PYTHON 'foreground cancellation reaps the isolated Git helper' '
+	git init cancel &&
+	git -C cancel remote add origin ssh://127.0.0.1:1/test &&
+	write_script mock-ssh <<-\EOF &&
+	echo $$ >"$TEST_PID" &&
+	exec sleep 30
+	EOF
+	python3 "$TEST_DIRECTORY"/../xfile/tests/cancel.py
+'
+
+test_expect_success XFILE_PYTHON 'TURN checks authentication, cancellation, renewal and reconnect limits' '
+	slow= &&
+	if test_have_prereq EXPENSIVE
+	then
+		slow=--slow &&
+		test-tool genrandom turn 1048576 >alpha/project/turn.step
+	else
+		test-tool genrandom turn 16384 >alpha/project/turn.step
+	fi &&
+	device alpha xfile add --local-only -- turn.step &&
+	expected=turn.step &&
+	start_link --file=turn.step &&
+	python3 "$TEST_DIRECTORY"/../xfile/tests/turn.py "$XFILE_TEST_PORT" $slow &&
+	test_cmp alpha/project/turn.step beta/project/turn.step &&
+	inventory >after &&
+	test_cmp before after
+'
+
+# Unlike the loopback-only fixtures above, pairing binds the default
+# TCP listeners. Require explicit opt-in on an isolated test host.
+test_lazy_prereq XFILE_PAIRING '
+	test_bool_env GIT_TEST_XFILE_PAIRING false &&
+	python3 -c "import pty"
+'
+
+prepare_pair () {
+	for who in publisher receiver
+	do
+		mkdir -m 700 "$who" &&
+		git init "$who/project" &&
+		git -C "$who/project" remote add origin "$TRASH_DIRECTORY/origin" ||
+		return 1
+	done &&
+	mkdir publisher/project/docs &&
+	echo draft >publisher/project/docs/note &&
+	HOME="$PWD/publisher" git -C publisher/project xfile add docs
+}
+
+test_expect_success XFILE_PAIRING 'first link pairs the selected device without configuration' '
+	prepare_pair &&
+	mkdir publisher/project/private &&
+	echo model >publisher/project/model.step &&
+	device publisher xfile add --local-only -- private &&
+	device publisher xfile add model.step &&
+	python3 "$TEST_DIRECTORY"/../xfile/tests/pair.py directory &&
+	test_cmp publisher/project/docs/note receiver/project/docs/note &&
+	test_path_is_missing receiver/project/private &&
+	test_path_is_missing receiver/project/model.step &&
+	python3 "$TEST_DIRECTORY"/../xfile/tests/pair.py file &&
+	test_cmp publisher/project/model.step receiver/project/model.step &&
+	inventory >after &&
+	test_cmp before after
+'
+
+test_expect_success XFILE_PAIRING,PTHREADS 'link shows the paired receiver and each selected directory' '
+	mkdir multi &&
+	(
+		cd multi &&
+		prepare_pair &&
+		mkdir publisher/project/extra &&
+		echo second >publisher/project/extra/note &&
+		HOME="$PWD/publisher" git -C publisher/project xfile add extra &&
+		python3 "$TEST_DIRECTORY"/../xfile/tests/pair.py all &&
+		test_cmp publisher/project/docs/note receiver/project/docs/note &&
+		test_cmp publisher/project/extra/note receiver/project/extra/note
+	)
+'
+
+test_expect_success XFILE_PAIRING 'a single-use invitation works without echoing the code' '
+	mkdir invitation &&
+	(
+		cd invitation &&
+		prepare_pair &&
+		python3 "$TEST_DIRECTORY"/../xfile/tests/pair.py code &&
+		test_cmp publisher/project/docs/note receiver/project/docs/note
+	)
+'
+
+test_done
diff --git a/t/t7531-xfile-protect.sh b/t/t7531-xfile-protect.sh
new file mode 100755
index 0000000000000000000000000000000000000000..0b95f19aafd2ad2c747bfba1534d261af17c05a6
--- /dev/null
+++ b/t/t7531-xfile-protect.sh
@@ -0,0 +1,79 @@
+#!/bin/sh
+
+test_description='worktree protection without the XFile engine'
+
+. ./test-lib.sh
+
+test_expect_success 'no registry leaves ordinary paths alone' '
+	test_commit base &&
+	echo ordinary >model &&
+	git add model &&
+	git ls-files --error-unmatch model &&
+	git reset -- model &&
+	echo sensitive >model
+'
+
+test_expect_success 'manual registration is local to this worktree' '
+	echo model >.git/xfile-protected &&
+	git worktree add --detach other &&
+	echo second >other/model &&
+	git -C other add model &&
+	git -C other ls-files --error-unmatch model &&
+	test_must_fail git add -f model &&
+	git worktree remove -f other
+'
+
+test_expect_success 'forced and alternate-index staging leave no object' '
+	oid=$(git hash-object model) &&
+	test_must_fail git add -A &&
+	test_must_fail git update-index --add model &&
+	test_must_fail env GIT_INDEX_FILE="$PWD/alternate" git add -f model &&
+	test_path_is_missing alternate &&
+	test_must_fail git ls-files --error-unmatch model &&
+	test_must_fail git cat-file -e "$oid"
+'
+
+test_expect_success 'directory, ancestor, case and component boundaries' '
+	mkdir -p drawings/part &&
+	echo contents >drawings/part/shape &&
+	echo Drawings >.git/xfile-protected &&
+	test_must_fail git add -f drawings/part/shape &&
+	echo drawings/part/shape >.git/xfile-protected &&
+	echo retain >aaa &&
+	echo ordinary >drawings-old &&
+	git add drawings-old &&
+	for mode in -ndx -fdx -idx
+	do
+		test_must_fail git clean "$mode" </dev/null >out 2>err &&
+		test_grep XFile-protected err &&
+		test_path_is_file aaa &&
+		test_path_is_file drawings/part/shape || return 1
+	done
+'
+
+test_expect_success 'malformed registry blocks clean and staging' '
+	for bad in "../model" "a//b" "/absolute" ".git/index" ""
+	do
+		printf "%s\n" "$bad" >.git/xfile-protected &&
+		test_must_fail git add -f model &&
+		test_must_fail git clean -fdx &&
+		test_path_is_file model || return 1
+	done
+'
+
+test_expect_success PERL,!MINGW 'clean rechecks the entire selection after user input' '
+	test_create_repo paused &&
+	(
+		cd paused &&
+		mkdir sub &&
+		echo keep >sub/aaa &&
+		echo private >sub/z &&
+		test_expect_code 128 "$PERL_PATH" \
+			"$TEST_DIRECTORY/../xfile/tests/clean-prompt.perl" 2>err &&
+		test_grep "XFile-protected path: sub/z" err &&
+		test_path_is_file sub/aaa &&
+		test_path_is_file sub/z
+	)
+'
+
+test_done
diff --git a/t/t7532-xfile-modules.sh b/t/t7532-xfile-modules.sh
new file mode 100755
index 0000000000000000000000000000000000000000..0f3fb37244ef50260aefa53ffb790319d1ced5cd
--- /dev/null
+++ b/t/t7532-xfile-modules.sh
@@ -0,0 +1,202 @@
+#!/bin/sh
+
+test_description='XFile source boundaries and local engine dispatch'
+
+. ./test-lib.sh
+
+test_expect_success PERL 'production dependencies and build manifests agree' '
+	(
+		cd "$TEST_DIRECTORY/.." &&
+		"$PERL_PATH" xfile/tests/check-modules.perl
+	)
+'
+
+test_expect_success 'Git protection works with an empty exec directory' '
+	mkdir empty &&
+	echo local-only >.git/xfile-protected &&
+	echo private >local-only &&
+	test_must_fail env GIT_EXEC_PATH="$PWD/empty" git add -f local-only 2>err &&
+	test_grep XFile err &&
+	test_path_is_file local-only &&
+	test_must_fail git ls-files --error-unmatch local-only
+'
+
+if test -z "$NO_XFILE_ENGINE"
+then
+	test_set_prereq XFILE_ENGINE
+fi
+
+test_expect_success XFILE_ENGINE 'reject unknown and incomplete requests before opening a device' '
+	mkdir -m 700 device &&
+	XFILE_HOME="$PWD/device" &&
+	export XFILE_HOME &&
+	engine="$GIT_BUILD_DIR/xfile-engine$X" &&
+	test_expect_code 128 "$engine" --xfile-api=2 xfile list &&
+	test_expect_code 128 "$engine" --xfile-api=1 unexpected list &&
+	test_expect_code 128 "$engine" --xfile-api=1 xfile &&
+	test_expect_code 128 "$engine" --xfile-api=1 xfile "" &&
+	test_dir_is_empty device
+'
+
+test_expect_success XFILE_ENGINE 'bound argument count before service dispatch' '
+	set -- &&
+	for i in $(test_seq 256)
+	do
+		set -- "$@" --json || return 1
+	done &&
+	test_expect_code 128 "$engine" --xfile-api=1 xfile list "$@" &&
+	test_dir_is_empty device
+'
+
+test_expect_success XFILE_ENGINE 'a stream cannot exceed the rights granted by Core' '
+	"$GIT_BUILD_DIR/test-xfile-stream$X"
+'
+
+test_expect_success XFILE_ENGINE 'invalid paths leave a new account untouched' '
+	test_create_repo unused &&
+	(
+		sane_unset XFILE_HOME XFILE_UNLOCK_FILE XFILE_VAULT_DIR XFILE_UNLOCK_BACKEND &&
+		HOME="$TRASH_DIRECTORY/unused-home" &&
+		export HOME &&
+		mkdir -m 700 "$HOME" &&
+		test_expect_code 2 git -C unused xfile add -- absent &&
+		test_expect_code 2 git -C unused xfile--service protect release -- ../invalid &&
+		test_dir_is_empty "$HOME" &&
+		test_path_is_missing unused/.git/xfile-instance
+	)
+'
+
+test_expect_success XFILE_ENGINE 'Core opens lazily and supports a local lifecycle' '
+	test_create_repo core &&
+	(
+		sane_unset XFILE_HOME XFILE_UNLOCK_FILE XFILE_VAULT_DIR XFILE_UNLOCK_BACKEND &&
+		HOME="$TRASH_DIRECTORY/core-home" &&
+		export HOME &&
+		mkdir -m 700 "$HOME" &&
+		cd core &&
+		echo private >model.step &&
+		"$GIT_BUILD_DIR/test-xfile-core$X" &&
+		test_path_is_file model.step &&
+		git add model.step
+	)
+'
+
+test_expect_success XFILE_ENGINE 'network settings are protected, optional and independent of identity' '
+	test_config xfile.turn untrusted.example:9000 &&
+	test_config xfile.stun invalid &&
+	(
+		HOME="$TRASH_DIRECTORY/config-home" &&
+		export HOME &&
+		sane_unset GIT_CONFIG_GLOBAL XFILE_HOME &&
+		mkdir -m 700 "$HOME" &&
+		printf "stun off\\nturn off\\n" >expect &&
+		git xfile config >actual &&
+		test_cmp expect actual &&
+		test_dir_is_empty "$HOME" &&
+		git xfile config stun stun.example:3478 &&
+		git xfile config turn "[::1]:3478" &&
+		printf "stun stun.example:3478\\nturn [::1]:3478\\n" >expect &&
+		git xfile config >actual &&
+		test_cmp expect actual &&
+		git xfile config turn off &&
+		test "$(git xfile config turn)" = off &&
+		test "$(git config --global xfile.stun)" = stun.example:3478 &&
+		test_path_is_missing "$HOME/.xfile-device-unlock"
+	)
+'
+
+test_expect_success XFILE_ENGINE 'reject unsafe server addresses without writing settings' '
+	(
+		GIT_CONFIG_GLOBAL="$TRASH_DIRECTORY/no-server-config" &&
+		export GIT_CONFIG_GLOBAL &&
+		for server in user@site:9 bad:0 host:65536 :123 a..b:1 \
+			"[bad]:1" "two words:2" "-bad:3" "udp://host:42" "host:9/path"
+		do
+			test_expect_code 2 git xfile config turn "$server" || exit 1
+		done &&
+		test_expect_code 2 git xfile config unknown value &&
+		test_expect_code 2 git xfile config stun good:3478 injected &&
+		test_path_is_missing "$GIT_CONFIG_GLOBAL"
+	)
+'
+
+test_expect_success XFILE_ENGINE 'request deadlines are bounded and specific to network clients' '
+	test_expect_code 2 git xfile clone --timeout=0 &&
+	test_expect_code 2 git xfile clone --timeout=65536 &&
+	test_expect_code 2 git xfile clone --timeout=-1 &&
+	test_expect_code 2 git xfile list --timeout=1 &&
+	test_expect_code 2 git xfile list --available --timeout=2 --timeout=3 &&
+	test_expect_code 2 git xfile link --timeout=10 &&
+	test_dir_is_empty device
+'
+
+test_expect_success XFILE_ENGINE 'recipient, delegate and in-flight grants expire independently' '
+	mkdir grants &&
+	(
+		cd grants &&
+		mkdir -m 700 source destination work target &&
+		echo secret >work/sample &&
+		"$GIT_BUILD_DIR/test-xfile-stream$X" grants &&
+		test_dir_is_empty target
+	)
+'
+
+test_lazy_prereq XFILE_HARDLINK '
+	>probe &&
+	ln probe probe.link &&
+	rm probe probe.link
+'
+
+test_expect_success XFILE_ENGINE,XFILE_HARDLINK 'refuse a linked vault lock without changing user files' '
+	(
+		sane_unset XFILE_HOME XFILE_UNLOCK_FILE XFILE_VAULT_DIR XFILE_UNLOCK_BACKEND &&
+		HOME="$TRASH_DIRECTORY/lock-home" &&
+		export HOME &&
+		mkdir -m 700 "$HOME" &&
+		test_create_repo locked &&
+		echo original >expect &&
+		cp expect locked/file &&
+		git -C locked xfile add --local-only -- file &&
+		set -- "$HOME"/.local/state/git-xfile/trees/*/lock &&
+		test "$#" = 1 &&
+		ln "$1" saved-lock &&
+		test_expect_code 7 git -C locked xfile clean &&
+		test_cmp expect locked/file &&
+		rm saved-lock &&
+		git -C locked xfile list --json >actual &&
+		echo "[{\"path\":\"file\",\"kind\":\"file\",\"state\":\"published\",\"bytes\":9,\"expires\":0}]" >expect &&
+		test_cmp expect actual
+	)
+'
+
+test_expect_success XFILE_ENGINE 'option parsing keeps exact grant names and literal paths' '
+	test_create_repo args &&
+	(
+		sane_unset XFILE_HOME XFILE_UNLOCK_FILE XFILE_VAULT_DIR XFILE_UNLOCK_BACKEND &&
+		HOME="$TRASH_DIRECTORY/args-home" &&
+		export HOME &&
+		mkdir -m 700 "$HOME" &&
+		cd args &&
+		mkdir sub &&
+		cd sub &&
+		echo literal >./--to=beta &&
+		test_expect_code 2 git xfile add --to beta -- secret &&
+		test_expect_code 2 git xfile add --to= -- secret &&
+		test_expect_code 2 git xfile add --t=beta -- secret &&
+		test_expect_code 2 git xfile add --no-local-only -- secret &&
+		test_expect_code 2 git xfile add --ttl=2h --ttl=1h -- secret &&
+		test_expect_code 2 git xfile add --dry -- secret &&
+		test_expect_code 2 git xfile link --file=a --file=b --to=beta &&
+		test_expect_code 2 git xfile clone --host=a --host=b &&
+		test_expect_code 2 git xfile del --local-only -- secret &&
+		test_expect_code 2 git xfile list --all &&
+		test_path_is_missing ../../.git/xfile-instance &&
+		git xfile add --local-only -- --to=beta &&
+		git xfile list --json >actual &&
+		test_grep "sub/--to=beta" actual &&
+		git xfile del -- --to=beta &&
+		test_path_is_file ./--to=beta
+	)
+'
+
+test_done
diff --git a/unpack-trees.c b/unpack-trees.c
index 65283eb480c445714070856d3987b513b5188368..02ebe5f2942034056ebafaa9cbed6c1dd6680b81 100644
--- a/unpack-trees.c
+++ b/unpack-trees.c
@@ -1,7 +1,7 @@
 #define DISABLE_SIGN_COMPARE_WARNINGS
 
 #include "git-compat-util.h"
-#include "xfile/protect.h"
+#include "xfile/protect/protect.h"
 #include "advice.h"
 #include "strvec.h"
 #include "repository.h"
diff --git a/xfile/README.md b/xfile/README.md
new file mode 100644
index 0000000000000000000000000000000000000000..8fd886ae807667e55b160f7dd2cd00c51a428252
--- /dev/null
+++ b/xfile/README.md
@@ -0,0 +1,92 @@
+# XFile boundaries
+
+XFile shares selected, untracked paths between devices. Git still owns the
+index, object database, refs and history. A worktree path is the common
+coordinate. Each XFile revision identifies a local snapshot outside Git history.
+
+## Build and call paths
+
+* Git links the read-only part of **protect/**. Staging, cleanup and checkout
+  consult worktree-local rules. They need neither credentials nor a running
+  device service. Only explicit XFile operations update the registry.
+  Taking the index lock starts a new protection snapshot. Interactive
+  clean checks the final selection again after the prompt, before it
+  removes any candidate.
+* The builtins in `builtin/xfile.c` handle help, version and dispatch.
+  `xfile/cli/options.c` uses Git's parse-options API. Grant options require
+  an exact name and an attached value. Use `--` before a path that starts
+  with a dash. Use `git xfile clone` to receive files. Ordinary `git clone`
+  never starts XFile.
+* The optional xfile-engine executable links **core/**, **identity/**,
+  **vault/**, **transport/**, **crypto/**, the registry writer and Git
+  utilities. The engine can be omitted with NO_XFILE_ENGINE or the Meson
+  xfile_engine option. CMake builds the Git side only.
+* A foreground client can set a whole-request deadline. The process ID
+  names one live API request. Cancellation propagates to the active Git
+  helper group before the engine exits. Ordinary frame deadlines apply
+  even without a request timeout.
+* **tests/** supplies the dependency checks and peer fixtures. The entry
+  points stay in ../t/ so Git's test harness discovers them.
+
+## Ownership
+
+Core borrows the repository and error buffer until teardown. Opening
+the context resolves only the worktree. The first operation needing
+storage unlocks one store. A failed activation requires a fresh context.
+Identity manages the device profile and a separate, owner-only unlock file.
+A missing key for an existing identity requires recovery. No system
+keychain or background service is needed. STUN and TURN are opt-in.
+Vault owns the wrapping key and clears it on error and close. Journal
+recovery and GC share private transaction helpers and run under the
+exclusive vault lock.
+The item types in core/item.h carry metadata only. The stream API in
+vault/stream.h is the only Vault interface for Transport.
+
+Core selects the discovery backend in `xfile/core/discovery.c`. Only
+protected configuration can select Git-hosted announcements. The CLI
+supplies the requested scope and whether it can prompt. Core checks the
+checkout bindings before using the selected backend and the caller
+clears the discovery state when the request ends.
+
+Core selects the invitation scope and rechecks the project binding before
+accepting a peer. Identity resolves recipients and delegates from one
+profile snapshot. Refreshing a local-only item does not grant access.
+Core fixes publication scope or the receive policy before starting a
+transfer. Vault binds a publisher to its authenticated peer and checks
+the selected revision and live grants. An inventory refresh can invalidate
+a withdrawn subscription. Only fetch streams can apply data, using the
+guard supplied by Core. The guard locks and refreshes the Git index before
+installing protection. A failed transfer must not undo a protection rule.
+
+Identity opens an opaque device key for each client or listener. Workers
+borrow it until they finish. The handle supplies the public ID, the lease
+cache identifier, the bulletin agreement and the authenticated handshake.
+Crypto owns the encrypted session and backend interface. Transport still
+runs in the same engine process. These C interfaces constrain module
+dependencies. All code in the process runs with the same privileges.
+
+A direct link freezes the displayed selection before pairing, checks the
+confirmed device against protected policy, and serves only that peer until
+the process exits. Pairing stores the peer profile. Only an explicit
+directory invitation adds a persistent grant. Vault keeps snapshot encoding
+and verified extraction together in snapshot.c. The catalog owns record
+changes. apply.c verifies received data and handles atomic replacement.
+recovery.c checks the owner, path and revision before replaying an intent.
+gc.c reclaims unused data only after recovery succeeds.
+
+## Checks
+
+Run t7529 through t7532 from ../t/ after building. Set GIT_TEST_XFILE_TCP=true
+on a host that permits local listeners. The Core test needs no network.
+The stream driver checks access restrictions without opening a store.
+Its `grants` mode uses two private test stores and temporary keys to
+exercise expiry and withdrawal. Peer tests use isolated homes, the
+default unlock file and loopback connections. They check the source,
+recipient, third device and local bare remote inventories. No Git
+hosting account is needed.
+
+Set GIT_TEST_XFILE_PAIRING=true in addition to GIT_TEST_XFILE_TCP=true
+on an isolated Python 3 test host to exercise interactive pairing.
+It needs the standard invitation and data ports available on the host.
+Run t7530 with GIT_TEST_LONG=true to exercise TURN renewal over a slow
+stream. The tests use a local relay fixture and a mock SSH helper.
diff --git a/xfile/cli/api.h b/xfile/cli/api.h
new file mode 100644
index 0000000000000000000000000000000000000000..f30b57bf5acd02a05a5396af4d23f516f113145c
--- /dev/null
+++ b/xfile/cli/api.h
@@ -0,0 +1,14 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+#ifndef XFILE_CLI_API_H
+#define XFILE_CLI_API_H
+
+/*
+ * One request per exec. The child inherits the caller's credentials and
+ * working directory. Its process ID identifies the request until exit.
+ * No credential data is passed through a shared command socket.
+ */
+#define XFILE_ENGINE_API "--xfile-api=1"
+#define XFILE_MAX_ARGS 256
+#define XFILE_MAX_REQUEST (128 * 1024)
+
+#endif
diff --git a/xfile/cli/engine.c b/xfile/cli/engine.c
new file mode 100644
index 0000000000000000000000000000000000000000..c8759f4d9169c732ff36a197eb3e2c09ee829d1d
--- /dev/null
+++ b/xfile/cli/engine.c
@@ -0,0 +1,664 @@
+#define USE_THE_REPOSITORY_VARIABLE
+
+#include "git-compat-util.h"
+#include "config.h"
+#include "abspath.h"
+#include "dir.h"
+#include "gettext.h"
+#include "json-writer.h"
+#include "path.h"
+#include "parse.h"
+#include "quote.h"
+#include "repository.h"
+#include "setup.h"
+#include "strbuf.h"
+
+#include "xfile/cli/api.h"
+#include "xfile/cli/options.h"
+#include "xfile/protect/validate.h"
+#include "xfile/transport/xfinvite.h"
+#include "xfile/identity/xfpair-store.h"
+#include "xfile/transport/xfrelay.h"
+#include "xfile/core/xflink-config.h"
+#include "xfile/core/discovery.h"
+#include "xfile/core/pairing.h"
+#include "xfile/core/session.h"
+#include "xfile/core/core.h"
+#include "xfile/identity/identity.h"
+#include "xfile/core/item.h"
+
+struct listing {
+	int json;
+	struct json_writer jw;
+};
+
+static int print_item(const struct xv_item *item, void *data)
+{
+	struct listing *list = data;
+	const char *state = xfile_item_state(item, time(NULL));
+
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
+	if (stored ? xfile_stored_path_ok(b.buf) : xfile_path_ok(b.buf))
+		return strbuf_detach(&b, NULL);
+	strbuf_release(&b);
+	return NULL;
+}
+
+#define DATA_PORT 47362
+#define DEFAULT_LISTEN "tcp:0.0.0.0:47362"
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
+static int serve_publication(struct repository *r, struct xfile_ctx *ctx,
+			     const struct options *o, const char *path,
+			     const struct xh_config *policy)
+{
+	struct xfile_pairing pair = {
+		.ctx = ctx, .wanted = path, .policy = policy,
+		.kind = o->file ? 'f' : 'd',
+	};
+	char listen[XP_ENDPOINT], host[XP_ENDPOINT], port[6];
+	int fd = -1, rc;
+	unsigned data_port;
+	size_t i;
+
+	rc = xfile_select_offers(&pair);
+	if (rc)
+		goto out;
+	if (!pair.count) {
+		error(_("no eligible XFile entry; use 'git xfile add' first "
+			"and select private entries explicitly"));
+		rc = 5;
+		goto out;
+	}
+	if (o->recipients) {
+		rc = xfile_serve_selection(ctx, pair.offers, pair.count, policy->allowed[0], -1);
+		goto out;
+	}
+	rc = xfile_project_origin(r, pair.origin);
+	if (rc) {
+		error(_("pairing requires the same origin URL in both checkouts"));
+		goto out;
+	}
+	xsnprintf(listen, sizeof(listen), "tcp:0.0.0.0:%u", o->data_port ? o->data_port : DATA_PORT);
+	rc = xp_pair_prepare(xfile_root(ctx), o->name, listen, NULL, &pair.base);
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
+	fprintf(stderr, "%s\n", policy ?
+		_("Share only these snapshots until you stop this link:") :
+		_("Grant the accepted device continuing access to these directories:"));
+	for (i = 0; i < pair.count; i++) {
+		fputs("  ", stderr);
+		quote_c_style(pair.offers[i].path, NULL, stderr, 0);
+		fputc('\n', stderr);
+	}
+	fprintf(stderr, "Invitation TCP port %u, data TCP port %u.\n",
+		o->port ? o->port : XI_DEFAULT_INVITE_PORT, data_port);
+	rc = xi_offer(invite_interface(o), o->port ? o->port : XI_DEFAULT_INVITE_PORT,
+		      data_port, pair.base.name, pair.base.workspace, pair.origin, !o->code, xfile_accept_pair, &pair);
+	if (!rc) {
+		fprintf(stderr, "Paired with %s. Sharing stays active until Ctrl-C.\n", pair.source);
+		rc = policy ? xfile_serve_selection(ctx, pair.offers, pair.count,
+						     pair.recipient, fd) :
+			xfile_serve(ctx, fd);
+	}
+out:
+	if (fd >= 0)
+		close(fd);
+	free(pair.offers);
+	return rc;
+}
+
+static int select_source(const struct options *o, const unsigned char origin[32],
+			 int paired, const struct xfile_discovery *discovery,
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
+		if (!paired) {
+			if (discovery->queried) {
+				if (discovery->result) {
+					xfile_discovery_error();
+					return discovery->result;
+				}
+				error("origin has no XFile publisher records and no local invitation was found; run git xfile link on the publishing device for this same origin and keep it online");
+				return 5;
+			}
+			fputs("No matching XFile invitation. Run git xfile link on the publisher or use --connect.\n", stderr);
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
+static int fetch(struct xfile_ctx *ctx, const struct xh_config *cfg,
+		 const struct options *o)
+{
+	struct xfile_fetch_options opts = {
+		.host = o->host,
+		.dir = o->dir,
+		.file = o->file,
+		.all = o->all,
+		.sealed = o->sealed,
+		.interactive = o->interactive,
+	};
+
+	return xfile_fetch(ctx, cfg, &opts);
+}
+
+static int execute(struct repository *r, struct xfile_ctx *state, const char *op,
+		   const struct options *o, const char *path)
+{
+	int rc;
+
+	if (!strcmp(op, "invite"))
+		return serve_publication(r, state, o, path, NULL);
+	if (o->available)
+		return xfile_available(state, o->json);
+	if (!strcmp(op, "list")) {
+		struct listing l = { .json = o->json, .jw = JSON_WRITER_INIT };
+		if (l.json)
+			jw_array_begin(&l.jw, 0);
+		rc = xfile_list(state, print_item, &l);
+		if (l.json && !rc) {
+			jw_end(&l.jw);
+			puts(l.jw.json.buf);
+		}
+		jw_release(&l.jw);
+		return rc;
+	}
+	if (!strcmp(op, "clean") || !strcmp(op, "del")) {
+		struct xv_summary summary = { 0 };
+		rc = xfile_withdraw(state, path, &summary);
+		if (!rc)
+			printf("withdrew %" PRIu64 " publication(s), removed %" PRIu64
+			       " subscription(s); %" PRIu64 " logical bytes; retained working files and ignore rules\n",
+			       summary.publications, summary.subscriptions, summary.bytes);
+		return rc;
+	}
+	if (!strcmp(op, "clone"))
+		return fetch(state, NULL, o);
+	if (!strcmp(op, "add")) {
+		struct xv_summary summary = { 0 };
+		struct xfile_add_options opts = {
+			.path = path,
+			.to = o->to,
+			.via = o->via,
+			.recipients = o->recipients,
+			.delegates = o->delegates,
+			.expires = o->expires,
+			.set_expiry = o->ttl,
+			.local_only = o->local,
+			.dry_run = o->dry,
+		};
+
+		rc = xfile_add(state, &opts, &summary);
+		if (!rc && o->dry)
+			printf("preview: %" PRIu64 " entries, %" PRIu64 " bytes\n",
+			       summary.entries, summary.bytes);
+		return rc;
+	}
+	return 2;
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
+static int audit_log(struct xfile_ctx *ctx, int json)
+{
+	struct listing list = { .json = json, .jw = JSON_WRITER_INIT };
+	int rc;
+	if (json)
+		jw_array_begin(&list.jw, 0);
+	rc = xfile_audit(ctx, print_event, &list);
+	if (json && !rc) {
+		jw_end(&list.jw);
+		puts(list.jw.json.buf);
+	}
+	jw_release(&list.jw);
+	return rc;
+}
+
+static int report_result(int rc)
+{
+	if (rc)
+		fprintf(stderr, "xfile: %s (exit %d)\n",
+			xfile_status_message(rc), rc);
+	return rc < 0 ? XFILE_IO : rc;
+}
+
+/* One foreground request per process. Use the same termination path as
+ * cancellation so Git restores the terminal and rolls back held locks. */
+static void request_timeout(int signo UNUSED)
+{
+	static const char message[] = "xfile: request timed out\n";
+	ssize_t ignored = write(2, message, sizeof(message) - 1);
+
+	(void)ignored;
+	raise(SIGTERM);
+}
+
+/* Preserve Git's installed cleanup handlers. */
+static int enable_request_signal(int sig)
+{
+	struct sigaction action;
+
+	if (sigaction(sig, NULL, &action))
+		return -1;
+	if (action.sa_handler == SIG_IGN && signal(sig, SIG_DFL) == SIG_ERR)
+		return -1;
+	return 0;
+}
+
+static int run_xfile(int argc, const char **argv, const char *prefix,
+		     struct repository *repo)
+{
+	struct options o = { 0 };
+	struct xfile_ctx *state = NULL;
+	struct strbuf err = STRBUF_INIT;
+	char *path = NULL;
+	char endpoint[XP_ENDPOINT] = { 0 };
+	unsigned char origin[32];
+	struct xfile_pairing pair = { 0 };
+	struct xfile_discovery discovery = { 0 };
+	struct xfile_discovery_request request = { 0 };
+	int rc, clone, inviting, linking;
+
+	rc = xfile_parse_options(argc, argv, &o);
+	if (rc)
+		return report_result(rc);
+	clone = !strcmp(argv[1], "clone");
+	if (clone || o.available) {
+		sigset_t unblock;
+
+		/*
+		 * exec preserves the caller's signal mask. A launcher may
+		 * have blocked cancellation or the alarm, even when the
+		 * corresponding dispositions are already correct.
+		 */
+		if (enable_request_signal(SIGINT) || enable_request_signal(SIGTERM))
+			return report_result(XFILE_IO);
+		sigemptyset(&unblock);
+		sigaddset(&unblock, SIGINT);
+		sigaddset(&unblock, SIGTERM);
+		if (o.timeout) {
+			if (signal(SIGALRM, request_timeout) == SIG_ERR)
+				return report_result(XFILE_IO);
+			sigaddset(&unblock, SIGALRM);
+		}
+		if (sigprocmask(SIG_UNBLOCK, &unblock, NULL))
+			return report_result(XFILE_IO);
+		if (o.timeout)
+			alarm(o.timeout);
+	}
+	inviting = !strcmp(argv[1], "invite");
+	linking = !strcmp(argv[1], "link");
+	request.publish = linking;
+	request.fetch = clone;
+	request.stop = o.stop;
+	request.prompt = (linking || inviting || clone) && can_prompt();
+	request.file = !!o.file;
+	request.dir = !!o.dir;
+	request.all = o.all;
+	request.auto_scope = o.auto_scope;
+	request.named = !!o.name;
+	request.invitation = o.connect || o.code || o.iface || o.name;
+	request.recipient = o.recipients ? o.to[0] : NULL;
+	rc = xfile_discover(repo, &request, &discovery);
+	if (rc)
+		goto out;
+	if (inviting && !request.prompt)
+		goto invalid;
+	if (clone && (!discovery.active || request.invitation) && !o.dir && !o.file &&
+	    (o.interactive || request.invitation || request.prompt)) {
+		int proceed = 0;
+		int paired = repo && repo_get_work_tree(repo) && !xp_check_root(repo_get_work_tree(repo));
+		if (!request.prompt)
+			goto invalid;
+		o.interactive = 1;
+		rc = xfile_project_origin(repo, origin);
+		if (rc == 4 && !paired)
+			error("pairing requires the same origin URL in both checkouts");
+		if (rc && !o.connect && paired) {
+			/* Legacy profiles can pair worktrees without a Git remote. */
+			proceed = 1;
+			rc = 0;
+		} else if (!rc)
+			rc = select_source(&o, origin, paired, &discovery, endpoint, pair.advertised, &proceed);
+		if (rc || !proceed)
+			goto out;
+	}
+	if ((inviting || linking) && (o.dir || o.file) &&
+	    !(path = item_path(prefix, o.dir ? o.dir : o.file, 1)))
+		goto invalid;
+	if (o.path && !(path = item_path(prefix, o.path, !strcmp(argv[1], "del"))))
+		goto invalid;
+	rc = xfile_ctx_open(repo, strcmp(argv[1], "list") || o.available,
+			    !o.available && !o.recipients && !o.delegates &&
+			    strcmp(argv[1], "clone"), &state, &err);
+	if (!rc && (linking || inviting || clone || o.available ||
+		    o.recipients || o.delegates))
+		rc = xfile_ctx_prepare(state);
+	if (!rc)
+		pair.ctx = state;
+	if (!rc && linking && o.stop) {
+		rc = xfile_stop(state);
+		goto out;
+	}
+	if (!rc)
+		rc = xfile_bind_discovery(state, &request, &discovery);
+	if (!rc && linking && discovery.direct) {
+		rc = serve_publication(repo, state, &o, path, &discovery.git);
+		goto out;
+	}
+	if (!rc && discovery.use_backend) {
+		if (linking)
+			rc = xfile_publish(state, discovery.active, o.name, path, !!o.file,
+					   o.all, o.auto_scope, o.foreground);
+		else
+			rc = fetch(state, discovery.active, &o);
+		goto out;
+	}
+	if (!rc && endpoint[0]) {
+		rc = xp_pair_prepare(xfile_root(state), o.name, DEFAULT_LISTEN, NULL, &pair.base);
+		if (!rc && o.name && strcmp(o.name, pair.base.name))
+			rc = 3;
+		if (!rc) {
+			memcpy(pair.origin, origin, sizeof(origin));
+			rc = xi_join(endpoint, pair.base.name, origin, !o.code,
+					     xfile_check_pair, xfile_accept_pair, &pair);
+		}
+		if (!rc)
+			o.host = pair.source;
+	}
+	if (!rc)
+		rc = execute(repo, state, argv[1], &o, path);
+	goto out;
+invalid:
+	rc = XFILE_INVALID;
+out:
+	if (err.len)
+		error("%s", err.buf);
+	xfile_clear_discovery(&discovery);
+	free(path);
+	xfile_ctx_free(state);
+	strbuf_release(&err);
+	return report_result(rc);
+}
+
+static int run_service(int argc, const char **argv, const char *prefix,
+		       struct repository *repo)
+{
+	struct xfile_ctx *state = NULL;
+	struct strbuf err = STRBUF_INIT;
+	struct strbuf store = STRBUF_INIT;
+	char *release_path = NULL;
+	int rc;
+
+	if (!strcmp(argv[1], "hub")) {
+		rc = xfile_device_paths(repo, &store);
+		if (!rc)
+			rc = xfile_prepare_device(repo, 0);
+		if (!rc)
+			rc = xl_admin(argc - 2, argv + 2, repo ? repo_get_work_tree(repo) : NULL);
+		goto done;
+	}
+	if (argc == 4 && !strcmp(argv[1], "run") && !strcmp(argv[2], "--role=relay") &&
+	    starts_with(argv[3], "--listen="))
+		return report_result(xp_relay_run(argv[3] + 9));
+	if (strcmp(argv[1], "run") && strcmp(argv[1], "gc") &&
+	    strcmp(argv[1], "protect") && strcmp(argv[1], "audit")) {
+		enum xfile_device_action action;
+		const char *path = NULL;
+
+		if (argc == 3 && !strcmp(argv[1], "identity") &&
+		    (!strcmp(argv[2], "init") || !strcmp(argv[2], "show"))) {
+			action = XFILE_SHOW_IDENTITY;
+		} else if (argc == 5 && !strcmp(argv[1], "config") &&
+			   (!strcmp(argv[2], "check") || !strcmp(argv[2], "import")) &&
+			   !strcmp(argv[3], "--file")) {
+			action = !strcmp(argv[2], "import") ?
+				XFILE_IMPORT_PROFILE : XFILE_CHECK_PROFILE;
+			path = argv[4];
+		} else {
+			return report_result(2);
+		}
+		rc = xfile_device_action(repo, action, path);
+		goto done;
+	}
+	if ((!strcmp(argv[1], "gc") && argc != 2) ||
+	    (!strcmp(argv[1], "run") && (argc != 3 || strcmp(argv[2], "--role=peer"))) ||
+	    (!strcmp(argv[1], "protect") && (argc != 5 || strcmp(argv[2], "release") ||
+					     strcmp(argv[3], "--"))))
+		return report_result(2);
+	if (!strcmp(argv[1], "protect") &&
+	    !(release_path = item_path(prefix, argv[4], 1)))
+		return report_result(2);
+	if (!strcmp(argv[1], "audit")) {
+		if (!(argc == 2 || (argc == 3 && !strcmp(argv[2], "--json"))) ||
+		    !repo || !repo_get_work_tree(repo))
+			return report_result(2);
+		rc = xfile_ctx_open(repo, 0, 1, &state, &err);
+		if (!rc)
+			rc = audit_log(state, argc == 3);
+		goto done;
+	}
+	rc = xfile_ctx_open(repo, 1, strcmp(argv[1], "run"), &state, &err);
+	if (!rc)
+		rc = xfile_ctx_prepare(state);
+	if (!rc && !strcmp(argv[1], "gc"))
+		rc = xfile_gc(state);
+	else if (!rc && release_path)
+		rc = xfile_release(state, release_path);
+	else if (!rc)
+		rc = xfile_serve(state, -1);
+done:
+	if (err.len)
+		error("%s", err.buf);
+	free(release_path);
+	strbuf_release(&store);
+	xfile_ctx_free(state);
+	strbuf_release(&err);
+	return report_result(rc);
+}
+
+/* Check the whole local envelope before repository setup or device access. */
+static int valid_request(int argc, const char **argv)
+{
+	size_t left = XFILE_MAX_REQUEST;
+
+	if (argc < 4 || argc > XFILE_MAX_ARGS || strcmp(argv[1], XFILE_ENGINE_API) ||
+	    (strcmp(argv[2], "xfile") && strcmp(argv[2], "xfile--service")) ||
+	    !*argv[3] || getuid() != geteuid() || getgid() != getegid())
+		return 0;
+	for (int i = 1; i < argc; i++) {
+		size_t len = strlen(argv[i]);
+
+		if (len >= left)
+			return 0;
+		left -= len + 1;
+	}
+	return 1;
+}
+
+static int server_config(int argc, const char **argv)
+{
+	const char *key = NULL;
+	char value[XP_ENDPOINT];
+
+	if (argc >= 3) {
+		if (!strcmp(argv[2], "turn"))
+			key = "xfile.turn";
+		else if (!strcmp(argv[2], "stun"))
+			key = "xfile.stun";
+		else
+			return 2;
+	}
+	if (argc > 4)
+		return 2;
+	if (argc == 4)
+		return xl_set_server(the_repository, key, argv[3]);
+	if (key) {
+		xl_server(key, value);
+		puts(value);
+	} else {
+		xl_server("xfile.stun", value);
+		printf("stun %s\n", value);
+		xl_server("xfile.turn", value);
+		printf("turn %s\n", value);
+	}
+	return 0;
+}
+
+int cmd_main(int argc, const char **argv)
+{
+	const char *prefix;
+	int nongit;
+	struct repository *repo;
+
+	if (!valid_request(argc, argv))
+		die(_("incompatible XFile engine invocation"));
+	argc -= 2;
+	argv += 2;
+	if (!strcmp(argv[0], "xfile") && !strcmp(argv[1], "config"))
+		return report_result(server_config(argc, argv));
+	prefix = setup_git_directory_gently(the_repository, &nongit);
+	repo = nongit ? NULL : the_repository;
+
+	if (!strcmp(argv[0], "xfile")) {
+		int rc = run_xfile(argc, argv, prefix, repo);
+
+		alarm(0);
+		return rc;
+	}
+	return run_service(argc, argv, prefix, repo);
+}
diff --git a/xfile/cli/options.c b/xfile/cli/options.c
new file mode 100644
index 0000000000000000000000000000000000000000..9581e83a713909a31c9e09bd54016c06a76b007a
--- /dev/null
+++ b/xfile/cli/options.c
@@ -0,0 +1,178 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+#include "git-compat-util.h"
+#include "gettext.h"
+#include "parse-options.h"
+#include "xfile/cli/options.h"
+#include "xfile/core/core.h"
+
+static int single_value(const struct option *opt, const char *arg, int unset UNUSED)
+{
+	const char **value = opt->value;
+
+	if (*value || !arg || !*arg)
+		return -1;
+	*value = arg;
+	return 0;
+}
+
+static int device(const struct option *opt, const char *arg, int unset UNUSED)
+{
+	struct options *o = opt->value;
+	int recipient = !strcmp(opt->long_name, "to");
+	size_t *nr = recipient ? &o->recipients : &o->delegates;
+	const char **values = recipient ? o->to : o->via;
+
+	if (!arg || !*arg || *nr >= XV_ACL)
+		return -1;
+	values[(*nr)++] = arg;
+	return 0;
+}
+
+static int expiry(const struct option *opt, const char *arg, int unset UNUSED)
+{
+	struct options *o = opt->value;
+
+	if (o->ttl || !arg || xfile_parse_expiry(arg, time(NULL), &o->expires))
+		return -1;
+	o->ttl = 1;
+	return 0;
+}
+
+static int positive_u16(const struct option *opt, const char *arg, int unset UNUSED)
+{
+	unsigned *value = opt->value;
+	unsigned long parsed;
+
+	if (*value || !arg || !*arg || strlen(arg) > 5 ||
+	    strspn(arg, "0123456789") != strlen(arg))
+		return -1;
+	parsed = strtoul(arg, NULL, 10);
+	if (!parsed || parsed > 65535)
+		return -1;
+	*value = parsed;
+	return 0;
+}
+
+/*
+ * Require --key=value, so an omitted value never consumes a path.
+ * OPTARG leaves a missing value for the callback to reject. Keeping
+ * unknown options disables abbreviations, including for grants.
+ */
+#define VALUE(key, dest, name, help, fn) \
+	OPT_CALLBACK_F(0, key, dest, name, help, PARSE_OPT_NONEG | PARSE_OPT_OPTARG, fn)
+#define FLAG(key, dest, help) OPT_BOOL_F(0, key, dest, help, PARSE_OPT_NONEG)
+
+int xfile_parse_options(int argc, const char **argv, struct options *o)
+{
+	const char *op = argv[1];
+	int add = !strcmp(op, "add"), del = !strcmp(op, "del");
+	int link = !strcmp(op, "link"), invite = !strcmp(op, "invite");
+	int clone = !strcmp(op, "clone"), list = !strcmp(op, "list");
+	struct parse_opt_ctx_t ctx;
+	const struct option add_opts[] = {
+		FLAG("dry-run", &o->dry, N_("preview registration")),
+		FLAG("local-only", &o->local, N_("keep the snapshot private")),
+		VALUE("serve-via", o, N_("device"), N_("authorize a deputy"), device),
+		VALUE("to", o, N_("device"), N_("authorize a recipient"), device),
+		VALUE("ttl", o, N_("duration"), N_("expire the grant"), expiry),
+		OPT_END()
+	};
+	const struct option list_opts[] = {
+		FLAG("available", &o->available, N_("list remote entries")),
+		FLAG("json", &o->json, N_("output JSON")),
+		VALUE("timeout", &o->timeout, N_("seconds"), N_("limit request time"), positive_u16),
+		OPT_END()
+	};
+	const struct option link_opts[] = {
+		FLAG("foreground", &o->foreground, N_("stay in the foreground")),
+		FLAG("auto", &o->auto_scope, N_("restore default scope")),
+		FLAG("stop", &o->stop, N_("stop publication")),
+		FLAG("all", &o->all, N_("offer eligible directories")),
+		VALUE("to", o, N_("device"), N_("choose a recipient"), device),
+		VALUE("name", &o->name, N_("alias"), N_("set local name"), single_value),
+		VALUE("file", &o->file, N_("path"), N_("publish one file"), single_value),
+		VALUE("dir", &o->dir, N_("path"), N_("publish one directory"), single_value),
+		OPT_END()
+	};
+	const struct option invite_opts[] = {
+		FLAG("all", &o->all, N_("offer eligible directories")),
+		FLAG("code", &o->code, N_("use an invitation code")),
+		VALUE("name", &o->name, N_("alias"), N_("set local name"), single_value),
+		VALUE("dir", &o->dir, N_("path"), N_("publish one directory"), single_value),
+		VALUE("interface", &o->iface, N_("address"), N_("choose network interface"), single_value),
+		VALUE("port", &o->port, N_("port"), N_("listen for invitations"), positive_u16),
+		VALUE("data-port", &o->data_port, N_("port"), N_("listen for transfers"), positive_u16),
+		OPT_END()
+	};
+	const struct option clone_opts[] = {
+		FLAG("interactive", &o->interactive, N_("select a source interactively")),
+		FLAG("all", &o->all, N_("fetch available directories")),
+		FLAG("sealed-only", &o->sealed, N_("keep received content sealed")),
+		FLAG("code", &o->code, N_("use an invitation code")),
+		VALUE("name", &o->name, N_("alias"), N_("set local name"), single_value),
+		VALUE("host", &o->host, N_("host"), N_("select a publisher"), single_value),
+		VALUE("connect", &o->connect, N_("endpoint"), N_("join an invitation"), single_value),
+		VALUE("file", &o->file, N_("path"), N_("fetch one file"), single_value),
+		VALUE("dir", &o->dir, N_("path"), N_("fetch one directory"), single_value),
+		VALUE("interface", &o->iface, N_("address"), N_("choose network interface"), single_value),
+		VALUE("timeout", &o->timeout, N_("seconds"), N_("limit request time"), positive_u16),
+		OPT_END()
+	};
+	const struct option empty[] = { OPT_END() };
+	const struct option *opts;
+	int end = 0, nr;
+
+	if (add)
+		opts = add_opts;
+	else if (list)
+		opts = list_opts;
+	else if (clone)
+		opts = clone_opts;
+	else if (link)
+		opts = link_opts;
+	else if (invite)
+		opts = invite_opts;
+	else if (del || !strcmp(op, "clean"))
+		opts = empty;
+	else
+		return XFILE_INVALID;
+
+	/* Keep the subcommand for dispatch and preserve the API's exit codes. */
+	parse_options_start(&ctx, argc - 1, argv + 1, NULL, opts,
+			    PARSE_OPT_KEEP_ARGV0 | PARSE_OPT_KEEP_DASHDASH |
+			    PARSE_OPT_NO_INTERNAL_HELP | PARSE_OPT_KEEP_UNKNOWN_OPT);
+	if (parse_options_step(&ctx, opts, NULL) != PARSE_OPT_DONE)
+		return XFILE_INVALID;
+	nr = parse_options_end(&ctx);
+	for (int i = 2; i <= nr; i++) {
+		if (!end && !strcmp(argv[i], "--")) {
+			end = 1;
+			continue;
+		}
+		if ((!end && *argv[i] == '-') || !(add || del) || o->path)
+			return XFILE_INVALID;
+		o->path = argv[i];
+	}
+	if (list && o->timeout && !o->available)
+		return XFILE_INVALID;
+	if ((o->dir && o->file) || (o->local && (o->recipients || o->delegates)))
+		return XFILE_INVALID;
+	if ((link || clone) && o->all &&
+	    (o->dir || o->file || o->connect || o->code || o->iface || o->interactive))
+		return XFILE_INVALID;
+	if (link) {
+		if (o->auto_scope && (o->dir || o->file || o->all || o->stop || o->recipients))
+			return XFILE_INVALID;
+		if ((o->stop && argc != 3) || o->recipients > 1 ||
+		    (o->recipients && !o->file && !o->dir))
+			return XFILE_INVALID;
+	}
+	if (invite && (!!o->all == !!o->dir))
+		return XFILE_INVALID;
+	if (clone && (o->dir || o->file) &&
+	    (o->interactive || o->connect || o->name || o->iface || o->code))
+		return XFILE_INVALID;
+	if ((o->connect && o->host) || ((add || del) && !o->path))
+		return XFILE_INVALID;
+	return 0;
+}
diff --git a/xfile/cli/options.h b/xfile/cli/options.h
new file mode 100644
index 0000000000000000000000000000000000000000..ca4b5a586a7fbb33772fb66ee18c67209eab8692
--- /dev/null
+++ b/xfile/cli/options.h
@@ -0,0 +1,21 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+#ifndef XFILE_CLI_OPTIONS_H
+#define XFILE_CLI_OPTIONS_H
+
+#include "xfile/core/item.h"
+
+struct options {
+	const char *path, *host, *dir, *file, *to[XV_ACL], *via[XV_ACL];
+	size_t recipients, delegates;
+	uint64_t expires;
+	int dry, local, ttl, available, json, sealed;
+	const char *iface, *connect, *name;
+	int interactive, all, code, foreground, stop;
+	int auto_scope;
+	unsigned port, data_port, timeout;
+};
+
+/* Borrow option values from argv. The caller zero-initializes the result. */
+int xfile_parse_options(int argc, const char **argv, struct options *o);
+
+#endif
diff --git a/xfile/core/core-internal.h b/xfile/core/core-internal.h
new file mode 100644
index 0000000000000000000000000000000000000000..7294f79035209f9dc4946e3adb3a3c365a1727b2
--- /dev/null
+++ b/xfile/core/core-internal.h
@@ -0,0 +1,19 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+#ifndef XFILE_CORE_INTERNAL_H
+#define XFILE_CORE_INTERNAL_H
+
+#include "xfile/core/core.h"
+#include "strbuf.h"
+#include "xfile/vault/xfvault.h"
+
+struct xfile_ctx {
+	struct repository *repo;
+	struct strbuf *err;
+	int create, legacy_local;
+	int attempted, open_status;
+	struct strbuf store, root;
+	struct xv_store *storage;
+	struct xv_ctx vault;
+};
+
+#endif
diff --git a/xfile/core/core.c b/xfile/core/core.c
new file mode 100644
index 0000000000000000000000000000000000000000..20d35a7cf5dcbe884e63147715e2c3290739646a
--- /dev/null
+++ b/xfile/core/core.c
@@ -0,0 +1,341 @@
+#include "git-compat-util.h"
+#include "abspath.h"
+#include "dir.h"
+#include "gettext.h"
+#include "lockfile.h"
+#include "path.h"
+#include "repository.h"
+#include "strbuf.h"
+#include "xfile/core/core-internal.h"
+#include "xfile/protect/validate.h"
+#include "xfile/vault/parts.h"
+#include "xfile/identity/identity.h"
+#include "xfile/protect/registry.h"
+#include "xfile/crypto/xfcrypto.h"
+#include "xfile/vault/xfvault.h"
+#include <sys/file.h>
+
+const char *xfile_status_message(int status)
+{
+	switch (status) {
+	case XFILE_OK:
+		return _("ok");
+	case XFILE_FAILED:
+		return _("operation failed");
+	case XFILE_INVALID:
+		return _("invalid argument, use git xfile -h");
+	case XFILE_CONFLICT:
+		return _("working tree, tracked path, or local data conflicts with this operation");
+	case XFILE_IDENTITY:
+		return _("identity, unlock file, or paired workspace profile is unavailable");
+	case XFILE_UNAVAILABLE:
+		return _("no accessible authorized source");
+	case XFILE_INTEGRITY:
+		return _("authentication, protocol, or integrity failure");
+	case XFILE_IO:
+		return _("storage or I/O failure");
+	case XFILE_AMBIGUOUS:
+		return _("select one source or item explicitly");
+	default:
+		return _("operation interrupted");
+	}
+}
+
+void xfile_ctx_free(struct xfile_ctx *ctx)
+{
+	if (!ctx)
+		return;
+	xv_store_close(ctx->storage);
+	strbuf_release(&ctx->store);
+	strbuf_release(&ctx->root);
+	free(ctx);
+}
+
+const char *xfile_root(const struct xfile_ctx *ctx)
+{
+	return ctx->root.buf;
+}
+
+static int owned_dir(const char *path, int create, struct strbuf *err)
+{
+	struct stat st;
+	if (lstat(path, &st) && errno == ENOENT && create) {
+		if (mkdir(path, 0700) && errno != EEXIST)
+			return XFILE_IO;
+	}
+	if (lstat(path, &st))
+		return errno == ENOENT ? XFILE_UNAVAILABLE : XFILE_IO;
+	if (!S_ISDIR(st.st_mode) || st.st_uid != geteuid() || (st.st_mode & 077)) {
+		strbuf_addf(err, _("XFile vault directory must be private and owned by the current user: %s"), path);
+		return XFILE_IDENTITY;
+	}
+	return 0;
+}
+
+/* Address a worktree by its local absolute path; bind the network identity
+ * separately using the locally imported project profile. */
+static int open_store(struct xfile_ctx *state, int create, int legacy_local,
+		      struct strbuf *err)
+{
+	struct repository *r = state->repo;
+	struct strbuf *root = &state->root, *store = &state->store;
+	unsigned char digest[32], instance[32];
+	struct xf_sha256_ctx hash;
+	int rc;
+	size_t i;
+
+	rc = xfile_device_paths(r, store);
+	if (rc) {
+		if (rc == XFILE_IDENTITY)
+			strbuf_addstr(err, _("XFile device or vault paths are invalid, overlap the checkout, or conflict with the unlock backend"));
+		return rc;
+	}
+	rc = xfile_prepare_device(r, legacy_local);
+	if (rc) {
+		if (rc == XFILE_IDENTITY)
+			strbuf_addstr(err, _("cannot initialize or unlock this account's XFile device in this checkout; check its original state directory and unlock backend"));
+		return rc;
+	}
+	if (create && safe_create_leading_directories_no_share(store->buf) < 0)
+		return XFILE_IO;
+	rc = owned_dir(store->buf, create, err);
+	if (rc)
+		return rc;
+	strbuf_addstr(store, "/trees");
+	rc = owned_dir(store->buf, create, err);
+	if (rc)
+		return rc;
+	rc = xfile_local_record(r, "xfile-instance", create, NULL, instance);
+	if (rc)
+		return rc;
+	xf_sha256_init(&hash);
+	xf_sha256_update(&hash, instance, sizeof(instance));
+	xf_sha256_update(&hash, root->buf, root->len);
+	xf_sha256_final(&hash, digest);
+	strbuf_addch(store, '/');
+	for (i = 0; i < sizeof(digest); i++)
+		strbuf_addf(store, "%02x", digest[i]);
+	rc = owned_dir(store->buf, create, err);
+	if (rc)
+		return rc;
+	rc = xv_store_open(&state->storage, store->buf, root->buf, xp_wrap);
+	if (!rc)
+		state->vault.storage = state->storage;
+	if (rc == XFILE_IDENTITY)
+		strbuf_addstr(err, _("cannot load the unlock material for this checkout's XFile vault"));
+	return rc;
+}
+
+int xfile_ctx_open(struct repository *repo, int create, int legacy_local,
+		   struct xfile_ctx **out, struct strbuf *err)
+{
+	struct xfile_ctx *ctx;
+
+	*out = NULL;
+	if (!repo || !repo->gitdir || !repo_get_work_tree(repo))
+		return XFILE_INVALID;
+	CALLOC_ARRAY(ctx, 1);
+	ctx->repo = repo;
+	ctx->err = err;
+	ctx->create = create;
+	ctx->legacy_local = legacy_local;
+	strbuf_init(&ctx->store, 0);
+	strbuf_init(&ctx->root, 0);
+	if (!strbuf_realpath(&ctx->root, repo_get_work_tree(repo), 0)) {
+		xfile_ctx_free(ctx);
+		return XFILE_INVALID;
+	}
+	*out = ctx;
+	return 0;
+}
+
+int xfile_ctx_prepare(struct xfile_ctx *ctx)
+{
+	if (!ctx->attempted) {
+		ctx->open_status = open_store(ctx, ctx->create, ctx->legacy_local,
+					      ctx->err);
+		ctx->attempted = 1;
+	}
+	return ctx->open_status;
+}
+
+int xfile_parse_expiry(const char *text, uint64_t now, uint64_t *expires)
+{
+	char *end;
+	uintmax_t n, mul;
+
+	if (*text < '1' || *text > '9' || now > INT64_MAX)
+		return XFILE_INVALID;
+	errno = 0;
+	n = strtoumax(text, &end, 10);
+	if (errno || end == text || !*end || end[1] ||
+	    (*end != 'h' && *end != 'd'))
+		return XFILE_INVALID;
+	mul = *end == 'd' ? 86400 : 3600;
+	if (n > (INT64_MAX - now) / mul)
+		return XFILE_INVALID;
+	*expires = now + n * mul;
+	return 0;
+}
+
+int xfile_item_expired(const struct xv_item *item, uint64_t now)
+{
+	return item->expires && now >= item->expires;
+}
+
+const char *xfile_item_state(const struct xv_item *item, uint64_t now)
+{
+	if (xfile_item_expired(item, now))
+		return "expired";
+	if (!item->received)
+		return "published";
+	return item->materialized ? "ready" : "sealed";
+}
+
+int xfile_list(struct xfile_ctx *ctx, xv_cb cb, void *data)
+{
+	int rc = xfile_ctx_prepare(ctx);
+
+	if (rc == XFILE_UNAVAILABLE && !ctx->create)
+		return 0;
+	return rc ? rc : xv_list(&ctx->vault, NULL, cb, data);
+}
+
+int xfile_withdraw(struct xfile_ctx *ctx, const char *path,
+		   struct xv_summary *summary)
+{
+	int rc = xfile_ctx_prepare(ctx);
+
+	if (rc)
+		return rc;
+	if (path)
+		return xv_del_report(&ctx->vault, path, summary);
+	rc = xv_clean_report(&ctx->vault, summary);
+	return rc ? rc : xv_gc_parts(&ctx->vault, 1);
+}
+
+int xfile_gc(struct xfile_ctx *ctx)
+{
+	int rc = xfile_ctx_prepare(ctx);
+
+	if (!rc)
+		rc = xv_gc(&ctx->vault);
+
+	return rc ? rc : xv_gc_parts(&ctx->vault, 0);
+}
+
+int xfile_audit(struct xfile_ctx *ctx, xv_event_cb cb, void *data)
+{
+	unsigned char instance[32];
+	int rc;
+
+	/* A read-only audit on an unused checkout must not enroll a device. */
+	rc = xfile_local_record(ctx->repo, "xfile-instance", 0, NULL, instance);
+	if (!rc)
+		rc = xfile_ctx_prepare(ctx);
+	if (rc == XFILE_UNAVAILABLE)
+		return XFILE_OK;
+	return rc ? rc : xv_audit(&ctx->vault, cb, data);
+}
+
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
+int xfile_add(struct xfile_ctx *ctx, const struct xfile_add_options *opts,
+	      struct xv_summary *preview)
+{
+	struct repository *r = ctx->repo;
+	struct lock_file lock = LOCK_INIT;
+	const char *path = opts->path;
+	unsigned char acl[XV_ACL][32], via[XV_ACL][32];
+	struct stat st;
+	int pubfd, rc;
+
+	if (!path || !xfile_path_ok(path) || opts->recipients > XV_ACL ||
+	    opts->delegates > XV_ACL || (opts->dry_run && !preview) ||
+	    (opts->recipients && !opts->to) || (opts->delegates && !opts->via) ||
+	    (opts->local_only && (opts->recipients || opts->delegates)))
+		return XFILE_INVALID;
+	/* Reject missing or unsupported inputs before touching credentials.
+	 * Check again inside the index transaction before installing a rule. */
+	if (lstat(path, &st) || (!S_ISDIR(st.st_mode) && !S_ISREG(st.st_mode)))
+		return XFILE_INVALID;
+	rc = xfile_ctx_prepare(ctx);
+	if (rc)
+		return rc;
+	rc = xfile_resolve_grants(r, xfile_root(ctx),
+				  opts->to, opts->recipients, acl,
+				  opts->via, opts->delegates, via);
+	if (rc)
+		return rc;
+	rc = XFILE_CONFLICT;
+	pubfd = publication_lock(r);
+	if (pubfd < 0)
+		return XFILE_CONFLICT;
+	if (repo_hold_locked_index(r, &lock, 0) < 0)
+		goto out;
+	if (lstat(path, &st) || (!S_ISDIR(st.st_mode) && !S_ISREG(st.st_mode))) {
+		rc = XFILE_INVALID;
+		goto out;
+	}
+	if (xfile_tracked(r, path))
+		goto out;
+	rc = 0;
+	if (!opts->dry_run)
+		rc = xfile_install_rule(r, path, S_ISDIR(st.st_mode) ? 'd' : 'f');
+	if (rc)
+		goto out;
+
+	/* Once the rule is visible, snapshotting need not hold the index. */
+	rollback_lock_file(&lock);
+	rc = xv_add_via(&ctx->vault, path, (const unsigned char (*)[32])acl,
+			opts->recipients, opts->recipients || opts->local_only,
+			opts->expires, opts->set_expiry, opts->dry_run,
+			(const unsigned char (*)[32])via, opts->delegates,
+			opts->delegates || opts->local_only);
+	if (!rc && opts->dry_run)
+		rc = xv_preview(&ctx->vault, path, preview);
+out:
+	rollback_lock_file(&lock);
+	close(pubfd);
+	return rc;
+}
+
+static int release_unregistered(const char *path, void *data)
+{
+	struct repository *repo = data;
+	struct lock_file lock = LOCK_INIT;
+	int rc;
+
+	if (repo_hold_locked_index(repo, &lock, 0) < 0)
+		return XFILE_CONFLICT;
+	rc = xfile_release_rule(repo, path);
+	rollback_lock_file(&lock);
+	return rc;
+}
+
+int xfile_release(struct xfile_ctx *ctx, const char *path)
+{
+	int pubfd, rc = xfile_ctx_prepare(ctx);
+
+	if (rc)
+		return rc;
+	pubfd = publication_lock(ctx->repo);
+	if (pubfd < 0)
+		return XFILE_CONFLICT;
+	rc = xv_if_unused(&ctx->vault, path, release_unregistered, ctx->repo);
+	close(pubfd);
+	return rc;
+}
diff --git a/xfile/core/core.h b/xfile/core/core.h
new file mode 100644
index 0000000000000000000000000000000000000000..549fac74f5ecedcbbdb84909f2e78fdd67d6edce
--- /dev/null
+++ b/xfile/core/core.h
@@ -0,0 +1,68 @@
+#ifndef XFILE_CORE_H
+#define XFILE_CORE_H
+
+#include "xfile/core/item.h"
+
+struct repository;
+struct strbuf;
+struct xfile_ctx;
+
+/* Stable command outcomes, independent of errno and transport messages. */
+enum xfile_status {
+	XFILE_OK = 0,
+	XFILE_FAILED = 1,
+	XFILE_INVALID = 2,
+	XFILE_CONFLICT = 3,
+	XFILE_IDENTITY = 4,
+	XFILE_UNAVAILABLE = 5,
+	XFILE_INTEGRITY = 6,
+	XFILE_IO = 7,
+	XFILE_AMBIGUOUS = 8,
+};
+
+const char *xfile_status_message(int status);
+
+/*
+ * Borrow repo and err until free. Open resolves only the worktree root.
+ * The first storage operation validates device paths and unlocks the
+ * store. A failed activation is sticky; discard the context to retry.
+ * On open failure *out is NULL. Free accepts NULL and clears the key.
+ * All operations are synchronous and return the XFile command status.
+ */
+int xfile_ctx_open(struct repository *repo, int create, int legacy_local,
+		   struct xfile_ctx **out, struct strbuf *err);
+void xfile_ctx_free(struct xfile_ctx *ctx);
+
+/* Prepare before pairing or writing device bindings. Idempotent. */
+int xfile_ctx_prepare(struct xfile_ctx *ctx);
+
+/* Durations use whole hours or days. Caller supplies the reference time. */
+int xfile_parse_expiry(const char *text, uint64_t now, uint64_t *expires);
+int xfile_item_expired(const struct xv_item *item, uint64_t now);
+const char *xfile_item_state(const struct xv_item *item, uint64_t now);
+
+/* Borrowed until teardown. */
+const char *xfile_root(const struct xfile_ctx *ctx);
+int xfile_gc(struct xfile_ctx *ctx);
+int xfile_audit(struct xfile_ctx *ctx, xv_event_cb cb, void *data);
+
+/* All strings and arrays are borrowed for the duration of xfile_add(). */
+struct xfile_add_options {
+	const char *path;
+	const char *const *to, *const *via;
+	size_t recipients, delegates;
+	uint64_t expires;
+	int dry_run, local_only, set_expiry;
+};
+
+/* A dry run fills preview without installing a rule. */
+int xfile_add(struct xfile_ctx *ctx, const struct xfile_add_options *opts,
+	      struct xv_summary *preview);
+/* The callback runs under the vault read lock and must not re-enter it. */
+int xfile_list(struct xfile_ctx *ctx, xv_cb cb, void *data);
+/* NULL path withdraws all entries. Both forms retain files and protection. */
+int xfile_withdraw(struct xfile_ctx *ctx, const char *path,
+		   struct xv_summary *summary);
+int xfile_release(struct xfile_ctx *ctx, const char *path);
+
+#endif
diff --git a/xfile/core/discovery.c b/xfile/core/discovery.c
new file mode 100644
index 0000000000000000000000000000000000000000..1854366d0cef075545cdaabf96d36e663d293d8e
--- /dev/null
+++ b/xfile/core/discovery.c
@@ -0,0 +1,229 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+#include "git-compat-util.h"
+#include "config.h"
+#include "gettext.h"
+#include "repository.h"
+#include "xfile/core/core-internal.h"
+#include "xfile/core/discovery.h"
+#include "xfile/core/pairing.h"
+#include "xfile/core/xflink-config.h"
+#include "xfile/crypto/xfcrypto.h"
+#include "xfile/identity/identity.h"
+#include "xfile/transport/xfrgit.h"
+
+static int link_settings(const char *key, const char *value,
+			 const struct config_context *ctx UNUSED, void *data)
+{
+	struct xh_config *cfg = data;
+	if (!strcmp(key, "xfile.linkdirect"))
+		cfg->relay_only = !git_config_bool(key, value);
+	else if (cfg->git_routes && !strcmp(key, "xfile.alloweddevice")) {
+		if (!value || cfg->nr_allowed >= ARRAY_SIZE(cfg->allowed) ||
+		    xp_decode_hex(value, cfg->allowed[cfg->nr_allowed], 32))
+			die(_("invalid protected xfile.allowedDevice public key"));
+		cfg->nr_allowed++;
+	}
+	return 0;
+}
+
+enum link_backend { DIRECT, GIT_ORIGIN, COORDINATOR };
+
+static int link_backend(const char *key, const char *value,
+			const struct config_context *context UNUSED, void *data)
+{
+	enum link_backend *backend = data;
+
+	if (strcmp(key, "xfile.linkbackend"))
+		return 0;
+	if (value && !strcmp(value, "direct"))
+		*backend = DIRECT;
+	else if (value && !strcmp(value, "git"))
+		*backend = GIT_ORIGIN;
+	else if (value && !strcmp(value, "coordinator"))
+		*backend = COORDINATOR;
+	else
+		die(_("xfile.linkBackend must be direct, git or coordinator"));
+	return 0;
+}
+
+void xfile_discovery_error(void)
+{
+	error(_("cannot read XFile publisher records from origin; check this checkout's "
+		"origin configuration, network and noninteractive Git credentials"));
+}
+
+/* An existing checkout may still fetch from paired peers while offline.
+ * An explicit Git binding, however, must never silently change routes. */
+static int find_offers(struct repository *repo, const struct xfile_discovery_request *q,
+		       struct xfile_discovery *d)
+{
+	struct xg_remote remote = {
+		.root = d->git.git_root,
+		.url = d->git.git_origin,
+		.foreground_client = 1,
+	};
+	struct xg_ref records[XP_MAX_PEERS];
+	unsigned char stored[32];
+	size_t nr = 0;
+	int paired = !xp_check_root(remote.root);
+	int bound, required;
+
+	if (q->file && (paired ||
+			xfile_local_record(repo, "xfile-binding", 0, NULL, stored) != XFILE_UNAVAILABLE))
+		return 0;
+	bound = !xfile_local_record(repo, "xfile-git-binding", 0, NULL, stored);
+	if (paired && !q->all && !bound && !q->prompt)
+		return 0;
+	required = (q->dir && !paired) || q->file || q->all || bound || !q->prompt;
+	d->queried = 1;
+	d->result = xg_list(&remote, "refs/xfile/v6/offers/", records, ARRAY_SIZE(records), &nr);
+	if (!d->result && nr) {
+		d->active = &d->git;
+		return 0;
+	}
+	if (!required)
+		return 0;
+	if (d->result) {
+		xfile_discovery_error();
+		return d->result;
+	}
+	error(_("origin has no XFile publisher records; run git xfile link on the source "
+		"and keep it online"));
+	return XFILE_UNAVAILABLE;
+}
+
+static int probe_checkout(struct repository *repo, enum link_backend backend,
+			  const struct xfile_discovery_request *q, struct xfile_discovery *d)
+{
+	unsigned char origin[32], previous[32];
+	int rc;
+
+	if (q->stop || !repo || !repo_get_work_tree(repo) || xfile_project_origin(repo, origin))
+		return 0;
+
+	/* Check an existing binding even when its coordinator is dormant. */
+	if (backend == COORDINATOR ||
+	    xfile_local_record(repo, "xfile-link-binding", 0, NULL, previous) != XFILE_UNAVAILABLE) {
+		rc = xl_project(origin, repo_get_work_tree(repo), &d->hub);
+		if (rc && rc != XFILE_UNAVAILABLE) {
+			if (rc == XFILE_IDENTITY)
+				error(_("cannot read the trusted XFile coordinator enrollment for this checkout"));
+			return rc;
+		}
+		d->enrolled = !rc;
+	}
+	memcpy(d->git.workspace, origin, sizeof(d->git.workspace));
+	d->git.git_root = repo_get_work_tree(repo);
+	if (repo_config_get_string_tmp(repo, "remote.origin.url", &d->git.git_origin))
+		return XFILE_IDENTITY;
+
+	if (backend == COORDINATOR && d->enrolled) {
+		d->active = &d->hub;
+		git_protected_config(link_settings, &d->hub);
+	} else if (backend == GIT_ORIGIN) {
+		if (q->publish)
+			d->active = &d->git;
+		else if (q->fetch && !q->invitation) {
+			rc = find_offers(repo, q, d);
+			if (rc)
+				return rc;
+		}
+		if (d->active) {
+			xl_server("xfile.stun", d->git.stun);
+			git_protected_config(link_settings, &d->git);
+		}
+	}
+	return 0;
+}
+
+int xfile_discover(struct repository *repo, const struct xfile_discovery_request *q,
+		   struct xfile_discovery *d)
+{
+	enum link_backend backend = DIRECT;
+	int rc;
+
+	d->git.git_routes = 1;
+	if (q->publish || q->fetch)
+		git_protected_config(link_backend, &backend);
+	d->direct = backend == DIRECT;
+	if (q->publish && !q->stop && d->direct &&
+	    (q->auto_scope || q->all || (q->recipient && q->named) ||
+	     (!q->recipient && !q->prompt))) {
+		error(_("direct link requires an interactive terminal for pairing, "
+			"or one path and --to for a paired device"));
+		return XFILE_INVALID;
+	}
+	if (q->publish && !d->direct &&
+	    ((q->dir && q->recipient) || (q->file && !q->recipient)))
+		return XFILE_INVALID;
+
+	rc = probe_checkout(repo, backend, q, d);
+	if (rc)
+		return rc;
+	if (q->publish && d->active == &d->git && !q->file && !d->git.nr_allowed) {
+		error(_("set xfile.allowedDevice in protected configuration before linking directories"));
+		return XFILE_IDENTITY;
+	}
+	if (q->publish && q->file && !d->direct && d->active != &d->git) {
+		error(_("directed file links require Git-origin discovery"));
+		return XFILE_IDENTITY;
+	}
+	if (q->fetch && q->all && d->direct) {
+		error(_("select a paired file or directory explicitly"));
+		return XFILE_INVALID;
+	}
+	if (!d->active && ((q->publish && !d->direct && !q->stop) || (q->fetch && q->all))) {
+		error("%s", backend == COORDINATOR ?
+		      _("no trusted XFile coordinator enrollment for this project") :
+		      _("this checkout needs an origin for XFile rendezvous"));
+		return XFILE_IDENTITY;
+	}
+	d->use_backend = d->active && (q->publish ||
+		(q->fetch && !q->invitation && (!q->file || d->active == &d->git)));
+	return 0;
+}
+
+int xfile_bind_discovery(struct xfile_ctx *ctx, const struct xfile_discovery_request *q,
+			struct xfile_discovery *d)
+{
+	struct repository *repo = ctx->repo;
+	int rc;
+
+	rc = xfile_link_binding(repo, "xfile-link-binding", d->enrolled ? d->hub.workspace : NULL, 0);
+	if (rc == XFILE_IDENTITY)
+		error(_("cannot verify this checkout's saved XFile coordinator binding against its enrollment and origin"));
+	if (rc)
+		return rc;
+	rc = xfile_link_binding(repo, "xfile-git-binding", d->git.git_origin ? d->git.workspace : NULL, 0);
+	if (rc == XFILE_IDENTITY)
+		error(_("cannot verify this checkout's saved XFile Git binding against its current origin"));
+	if (rc)
+		return rc;
+
+	if (q->publish && d->direct) {
+		git_protected_config(link_settings, &d->git);
+		rc = xfile_check_binding(repo, xfile_root(ctx), !!q->recipient);
+		if (!rc && q->recipient)
+			rc = xfile_link_recipient(ctx, &d->git, q->recipient);
+		return rc;
+	}
+	if (!d->use_backend)
+		return 0;
+	if (q->publish && q->file) {
+		rc = xfile_link_recipient(ctx, &d->git, q->recipient);
+		if (rc)
+			return rc;
+	}
+	rc = xfile_check_binding(repo, xfile_root(ctx), 0);
+	if (rc == XFILE_IDENTITY)
+		error(_("cannot verify this checkout's legacy pairing profile and origin against its saved binding"));
+	if (rc)
+		return rc;
+	return xfile_link_binding(repo, d->active == &d->git ? "xfile-git-binding" : "xfile-link-binding",
+				  d->active->workspace, 1);
+}
+
+void xfile_clear_discovery(struct xfile_discovery *d)
+{
+	xf_wipe(d, sizeof(*d));
+}
diff --git a/xfile/core/discovery.h b/xfile/core/discovery.h
new file mode 100644
index 0000000000000000000000000000000000000000..2f58f822c3a58eabeec42a74e0349c43b0db1d91
--- /dev/null
+++ b/xfile/core/discovery.h
@@ -0,0 +1,33 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+#ifndef XFILE_DISCOVERY_H
+#define XFILE_DISCOVERY_H
+
+#include "xfile/core/core.h"
+#include "xfile/transport/xfhub.h"
+
+struct xfile_discovery_request {
+	int publish, fetch, stop, prompt;
+	int file, dir, all, auto_scope, named, invitation;
+	const char *recipient;
+};
+
+/*
+ * One checkout and request. Probe before opening the vault, verify saved
+ * bindings after opening it, and clear the result even on an early exit.
+ * The active pointer borrows storage from this structure.
+ */
+struct xfile_discovery {
+	struct xh_config hub, git;
+	struct xh_config *active;
+	int enrolled, queried, result;
+	int direct, use_backend;
+};
+
+int xfile_discover(struct repository *repo, const struct xfile_discovery_request *request,
+		   struct xfile_discovery *discovery);
+int xfile_bind_discovery(struct xfile_ctx *ctx, const struct xfile_discovery_request *request,
+			struct xfile_discovery *discovery);
+void xfile_discovery_error(void);
+void xfile_clear_discovery(struct xfile_discovery *discovery);
+
+#endif
diff --git a/xfile/core/item.h b/xfile/core/item.h
new file mode 100644
index 0000000000000000000000000000000000000000..3091fb862f8fbc6d4086c296f5af2a509684a37f
--- /dev/null
+++ b/xfile/core/item.h
@@ -0,0 +1,44 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+#ifndef XFILE_ITEM_H
+#define XFILE_ITEM_H
+
+#include <stddef.h>
+#include <stdint.h>
+
+#define XV_PATH 4096
+#define XV_ACL	64
+
+/* A borrowed view of one immutable revision, without vault or session keys. */
+struct xv_item {
+	char path[XV_PATH];
+	unsigned char share[16], version[16], owner[32];
+	uint64_t epoch, expires, bytes;
+	char kind; /* 'f' or 'd' */
+	int received, materialized;
+	unsigned char digest[32]; /* frozen SHA-256 from the authenticated owner */
+};
+typedef int (*xv_guard)(const char *path, char kind, void *);
+typedef int (*xv_cb)(const struct xv_item *, void *);
+
+struct xv_summary {
+	uint64_t entries, bytes, publications, subscriptions;
+};
+
+#define XV_PAIR_MAX 128
+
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
+
+#endif
diff --git a/xfile/core/pairing.c b/xfile/core/pairing.c
new file mode 100644
index 0000000000000000000000000000000000000000..5d8278b7ace1ca5fa74ddf5e0e27bf5d4e228364
--- /dev/null
+++ b/xfile/core/pairing.c
@@ -0,0 +1,139 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+#include "git-compat-util.h"
+#include "config.h"
+#include "gettext.h"
+#include "repository.h"
+#include "xfile/core/core-internal.h"
+#include "xfile/core/pairing.h"
+#include "xfile/crypto/xfcrypto.h"
+#include "xfile/identity/xfpair-store.h"
+#include "xfile/transport/xfhub.h"
+
+int xfile_project_origin(struct repository *r, unsigned char digest[32])
+{
+	char *url = NULL;
+
+	if (!r || repo_config_get_string(r, "remote.origin.url", &url) || !url || !*url) {
+		free(url);
+		return XFILE_IDENTITY;
+	}
+	xf_sha256(url, strlen(url), digest);
+	free(url);
+	return 0;
+}
+
+static int collect_offer(const struct xv_item *item, void *data)
+{
+	struct xfile_pairing *pair = data;
+
+	if (item->kind != pair->kind || item->received ||
+	    xfile_item_expired(item, time(NULL)) ||
+	    (pair->wanted && strcmp(pair->wanted, item->path)))
+		return 0;
+	if (pair->count >= XV_PAIR_MAX) {
+		error(_("too many entries for one invitation; use --dir"));
+		return XFILE_INVALID;
+	}
+	ALLOC_GROW(pair->offers, pair->count + 1, pair->alloc);
+	pair->offers[pair->count++] = *item;
+	return 0;
+}
+
+int xfile_select_offers(struct xfile_pairing *pair)
+{
+	int rc;
+
+	if (pair->offers || pair->count ||
+	    (pair->kind != 'd' && (pair->kind != 'f' || !pair->wanted)))
+		return XFILE_INVALID;
+	rc = xfile_ctx_prepare(pair->ctx);
+	if (rc)
+		return rc;
+	if (!pair->wanted)
+		return xv_list_linkable(&pair->ctx->vault, collect_offer, pair);
+	return xfile_list(pair->ctx, collect_offer, pair);
+}
+
+static int allowed_recipient(const struct xh_config *cfg, const unsigned char key[32])
+{
+	if (!cfg->nr_allowed)
+		return 1;
+	for (size_t i = 0; i < cfg->nr_allowed; i++)
+		if (!memcmp(cfg->allowed[i], key, 32))
+			return 1;
+	error(_("recipient is excluded by xfile.allowedDevice"));
+	return 0;
+}
+
+/* Check the binding before a new profile can become visible. A damaged or
+ * removed profile cannot replace a workspace already bound to this checkout. */
+int xfile_check_pair(const unsigned char workspace[16],
+		     const struct xp_node *remote, void *opaque)
+{
+	struct xfile_pairing *pair = opaque;
+	unsigned char origin[32];
+	int rc;
+
+	if (pair->policy && !allowed_recipient(pair->policy, remote->pub))
+		return XFILE_IDENTITY;
+	repo_config_clear(pair->ctx->repo);
+	if (xfile_project_origin(pair->ctx->repo, origin) ||
+	    memcmp(origin, pair->origin, sizeof(origin)) ||
+	    (*pair->advertised && strcmp(pair->advertised, remote->alias)))
+		return XFILE_IDENTITY;
+	rc = xfile_link_binding(pair->ctx->repo, "xfile-binding",
+				pair->base.pair_existing ? workspace : NULL, 0);
+	if (rc)
+		return rc;
+	if ((pair->count || pair->base.pair_existing) && memcmp(workspace, pair->base.workspace, 16))
+		return XFILE_IDENTITY;
+	if (!pair->count)
+		memcpy(pair->base.workspace, workspace, 16);
+	return xp_pair_check(&pair->base, remote->alias, remote->pub, remote->endpoint);
+}
+
+int xfile_accept_pair(const unsigned char workspace[16],
+		     const struct xp_node *remote, void *opaque)
+{
+	struct xfile_pairing *pair = opaque;
+	int rc = xfile_check_pair(workspace, remote, opaque);
+
+	if (rc)
+		return rc;
+	rc = xp_pair_merge(&pair->base, remote->alias, remote->pub, remote->endpoint);
+	if (!rc)
+		rc = xfile_check_binding(pair->ctx->repo, xfile_root(pair->ctx), 1);
+	if (!rc && pair->policy)
+		memcpy(pair->recipient, remote->pub, sizeof(pair->recipient));
+	else if (!rc && pair->count)
+		rc = xv_pair_grant(&pair->ctx->vault, pair->offers, pair->count, remote->pub);
+	if (!rc)
+		xsnprintf(pair->source, sizeof(pair->source), "%s", remote->alias);
+	return rc;
+}
+
+/* A command-line recipient may narrow an administrator's admission policy.
+ * Resolve aliases only through the profile already paired with this checkout. */
+int xfile_link_recipient(struct xfile_ctx *ctx, struct xh_config *cfg, const char *to)
+{
+	unsigned char key[32];
+
+	if (xp_decode_hex(to, key, sizeof(key))) {
+		int rc = xfile_resolve_grants(ctx->repo, xfile_root(ctx),
+					      &to, 1, &key, NULL, 0, NULL);
+
+		if (rc) {
+			error(_("cannot resolve paired recipient for this checkout"));
+			return rc;
+		}
+	}
+	if (xp_validate_recipient(key)) {
+		error(_("cannot verify recipient: unlock this device and select a different device"));
+		return XFILE_IDENTITY;
+	}
+	if (!allowed_recipient(cfg, key))
+		return XFILE_IDENTITY;
+	memcpy(cfg->allowed[0], key, sizeof(key));
+	cfg->nr_allowed = 1;
+	return 0;
+}
diff --git a/xfile/core/pairing.h b/xfile/core/pairing.h
new file mode 100644
index 0000000000000000000000000000000000000000..b3845c78733514f87a4ceaf4cd637d3160081fae
--- /dev/null
+++ b/xfile/core/pairing.h
@@ -0,0 +1,34 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+#ifndef XFILE_CORE_PAIRING_H
+#define XFILE_CORE_PAIRING_H
+
+#include "xfile/core/core.h"
+#include "xfile/identity/profile.h"
+
+/*
+ * One invitation or join. Borrow the context, policy and path until
+ * completion. The caller owns the resulting array, even on failure.
+ * A NULL path selects only directories opted into automatic publication.
+ */
+struct xfile_pairing {
+	struct xfile_ctx *ctx;
+	struct xp_profile base;
+	struct xv_item *offers;
+	size_t count, alloc;
+	const char *wanted;
+	char kind;
+	const struct xh_config *policy;
+	unsigned char recipient[32];
+	char source[XP_ALIAS], advertised[XP_ALIAS];
+	unsigned char origin[32];
+};
+
+int xfile_project_origin(struct repository *, unsigned char digest[32]);
+int xfile_select_offers(struct xfile_pairing *);
+int xfile_link_recipient(struct xfile_ctx *, struct xh_config *, const char *to);
+int xfile_check_pair(const unsigned char workspace[16],
+		     const struct xp_node *remote, void *data);
+int xfile_accept_pair(const unsigned char workspace[16],
+		      const struct xp_node *remote, void *data);
+
+#endif
diff --git a/xfile/posix-dir.h b/xfile/core/posix-dir.h
similarity index 100%
rename from xfile/posix-dir.h
rename to xfile/core/posix-dir.h
diff --git a/xfile/core/session.c b/xfile/core/session.c
new file mode 100644
index 0000000000000000000000000000000000000000..a3d09892b329267f541be11bc492c2ce6f6463bf
--- /dev/null
+++ b/xfile/core/session.c
@@ -0,0 +1,202 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+#include "git-compat-util.h"
+#include "lockfile.h"
+#include "read-cache-ll.h"
+#include "repository.h"
+#include "xfile/core/core-internal.h"
+#include "xfile/protect/validate.h"
+#include "xfile/protect/registry.h"
+#include "xfile/core/session.h"
+#include "xfile/identity/identity.h"
+#include "xfile/core/xflink-config.h"
+#include "xfile/transport/xfbulletin.h"
+#include "xfile/core/xflink-service.h"
+
+struct apply_index {
+	struct repository *repo;
+	struct lock_file lock;
+};
+
+static void release_apply_index(void *data)
+{
+	struct apply_index *apply = data;
+	rollback_lock_file(&apply->lock);
+}
+
+static int lock_apply_index(const char *path, char kind, void *data)
+{
+	struct apply_index *apply = data;
+	int rc;
+
+	if (repo_hold_locked_index(apply->repo, &apply->lock, 0) < 0)
+		return 3;
+	if (apply->repo->index)
+		discard_index(apply->repo->index);
+	rc = xfile_path_ok(path) ? xfile_install_rule(apply->repo, path, kind) : 2;
+	if (rc)
+		release_apply_index(apply);
+	return rc;
+}
+
+static int fetch_link(struct xv_stream *stream, const struct xh_config *cfg,
+		      const struct xfile_fetch_options *o,
+		      struct xv_transfer *transfer)
+{
+	struct xh_node nodes[XP_MAX_PEERS];
+	struct xg_remote remote = { .root = cfg->git_root, .url = cfg->git_origin,
+				    .foreground_client = 1 };
+	size_t nr = 0;
+	int rc;
+
+	if (cfg->git_routes)
+		rc = xb_lookup(&remote, cfg, cfg->stun[0] ? cfg->stun : NULL,
+			       nodes, ARRAY_SIZE(nodes), &nr);
+	else
+		rc = xh_list(cfg, nodes, &nr);
+	if (rc)
+		goto out;
+	if (!nr) {
+		fputs("xfile: no enrolled publisher online for this project\n", stderr);
+		rc = XFILE_UNAVAILABLE;
+		goto out;
+	}
+	rc = xv_begin_transfer(&stream->view, transfer);
+	if (!rc)
+		rc = xp_link_clone(stream, cfg, nodes, nr, o->host, o->dir, o->file,
+				   o->all, o->sealed);
+	if (rc == 5 && cfg->git_routes)
+		fputs("XFile transfer unavailable: check the selected scope and "
+		      "whether either peer can receive TCP. Git origin carries "
+		      "discovery records only.\n", stderr);
+	if (cfg->git_routes)
+		for (size_t i = 0; i < nr; i++)
+			xb_clear_node(nodes + i);
+out:
+	xf_wipe(nodes, sizeof(nodes));
+	return rc;
+}
+
+int xfile_fetch(struct xfile_ctx *ctx, const struct xh_config *cfg,
+		const struct xfile_fetch_options *o)
+{
+	char turn[XP_ENDPOINT];
+	struct xv_transfer transfer = { .release_guard = release_apply_index };
+	struct apply_index apply = { .repo = ctx->repo, .lock = LOCK_INIT };
+	struct xv_stream stream = {
+		.mode = XV_FETCH, .sealed = o->sealed,
+		.guard = lock_apply_index, .guard_data = &apply,
+	};
+	int rc = xfile_ctx_prepare(ctx);
+
+	if (rc)
+		return rc;
+	stream.view = ctx->vault;
+	if (cfg) {
+		rc = fetch_link(&stream, cfg, o, &transfer);
+		goto out;
+	}
+	rc = xfile_check_binding(ctx->repo, xfile_root(ctx), 1);
+	if (rc)
+		return rc;
+	if (!o->sealed && (o->file || (o->dir && strchr(o->dir, '/')))) {
+		const char *target = o->file ? o->file : o->dir;
+
+		if (!xfile_path_ok(target))
+			return 2;
+		rc = xv_can_apply(&stream.view, target);
+		if (rc)
+			goto out;
+	}
+	rc = xv_begin_transfer(&stream.view, &transfer);
+	if (rc)
+		goto out;
+	xl_server("xfile.turn", turn);
+	if (o->interactive)
+		rc = xp_pick_fetch(&stream, o->host, o->sealed, turn);
+	else
+		rc = xp_fetch(&stream, o->host, o->dir, o->file, 0, 0, o->sealed, turn);
+out:
+	release_apply_index(&apply);
+	xf_wipe(&transfer, sizeof(transfer));
+	return rc;
+}
+
+int xfile_available(struct xfile_ctx *ctx, int json)
+{
+	char turn[XP_ENDPOINT];
+	struct xv_stream stream = { .mode = XV_INVENTORY };
+	int rc = xfile_ctx_prepare(ctx);
+
+	if (rc)
+		return rc;
+	stream.view = ctx->vault;
+
+	rc = xfile_check_binding(ctx->repo, xfile_root(ctx), 1);
+	if (rc)
+		return rc;
+	xl_server("xfile.turn", turn);
+	return xp_fetch(&stream, NULL, NULL, NULL, 1, json, 0, turn);
+}
+
+int xfile_serve(struct xfile_ctx *ctx, int fd)
+{
+	struct xv_stream stream = { .mode = XV_SERVE };
+	int rc = xfile_ctx_prepare(ctx);
+
+	if (rc)
+		return rc;
+	rc = xfile_check_binding(ctx->repo, xfile_root(ctx), 1);
+	if (rc)
+		return rc;
+	stream.view = ctx->vault;
+	return xp_serve(&stream, fd);
+}
+
+/* The caller freezes the displayed selection before pairing. Check it
+ * again after confirmation, then enforce it on every request. */
+int xfile_serve_selection(struct xfile_ctx *ctx, const struct xv_item *items,
+			  size_t count, const unsigned char peer[32], int fd)
+{
+	struct xp_profile profile;
+	struct xv_stream stream = {
+		.mode = XV_SERVE,
+		.scope = {
+			.peer = peer, .file_recipient = peer,
+			.offers = items, .count = count,
+		},
+	};
+	size_t i;
+	int rc = xfile_ctx_prepare(ctx);
+
+	if (rc)
+		return rc;
+	stream.view = ctx->vault;
+	if (xp_load_profile(&profile) || !xv_matches_root(&ctx->vault, profile.root))
+		return 4;
+	for (i = 0; i < profile.count; i++)
+		if (!memcmp(profile.nodes[i].pub, peer, 32))
+			break;
+	if (i == profile.count)
+		return XFILE_IDENTITY;
+	rc = xfile_link_binding(ctx->repo, "xfile-binding", profile.workspace, 1);
+	if (rc)
+		return rc;
+	rc = xv_check_publication(&ctx->vault, items, count);
+	return rc ? rc : xp_serve(&stream, fd);
+}
+
+int xfile_publish(struct xfile_ctx *ctx, const struct xh_config *cfg,
+		  const char *alias, const char *path, int file, int all,
+		  int auto_scope, int foreground)
+{
+	int rc = xfile_ctx_prepare(ctx);
+
+	return rc ? rc : xl_publish(&ctx->vault, cfg, alias, path, file, all, auto_scope, foreground);
+}
+
+int xfile_stop(struct xfile_ctx *ctx)
+{
+	int rc = xfile_ctx_prepare(ctx);
+
+	return rc ? rc : xl_stop(&ctx->vault);
+}
diff --git a/xfile/core/session.h b/xfile/core/session.h
new file mode 100644
index 0000000000000000000000000000000000000000..b1cd228e46592d28399529129d2ca98b07c76c8b
--- /dev/null
+++ b/xfile/core/session.h
@@ -0,0 +1,27 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+#ifndef XFILE_SESSION_H
+#define XFILE_SESSION_H
+
+#include "xfile/core/core.h"
+
+struct xh_config;
+
+/* All arguments are borrowed until return. A NULL config selects the
+ * paired profile. Discovery and transfer use the same apply guard. */
+struct xfile_fetch_options {
+	const char *host, *dir, *file;
+	int all, sealed, interactive;
+};
+
+int xfile_fetch(struct xfile_ctx *, const struct xh_config *,
+		const struct xfile_fetch_options *);
+int xfile_available(struct xfile_ctx *, int json);
+int xfile_serve(struct xfile_ctx *, int fd);
+/* Borrow the frozen selection and an optional prebound listener (-1 to bind). */
+int xfile_serve_selection(struct xfile_ctx *, const struct xv_item *, size_t,
+			  const unsigned char peer[32], int fd);
+int xfile_publish(struct xfile_ctx *, const struct xh_config *, const char *alias,
+		  const char *path, int file, int all, int auto_scope, int foreground);
+int xfile_stop(struct xfile_ctx *);
+
+#endif
diff --git a/xfile/xflink-config.c b/xfile/core/xflink-config.c
similarity index 82%
rename from xfile/xflink-config.c
rename to xfile/core/xflink-config.c
index 21a071e062cd7dddb81ffb0419664216766e6528..4d1f6a73ba9eae25ffcea8e0bfc83f5ea99cdb90 100644
--- a/xfile/xflink-config.c
+++ b/xfile/core/xflink-config.c
@@ -3,12 +3,92 @@
  * a server pin, introduces a credential, or changes an enrollment. */
 #include "git-compat-util.h"
 #include "abspath.h"
+#include "config.h"
+#include "gettext.h"
+#include <arpa/inet.h>
 #include "lockfile.h"
 #include "path.h"
 #include "strbuf.h"
-#include "xflink-config.h"
+#include "xfile/core/xflink-config.h"
+#include "xfile/identity/device-key.h"
 #include <sys/file.h>
 
+/* Keep network configuration out of the repository and out of device
+ * profiles. An unset value and an explicit "off" both disable contact. */
+static int server_ok(const char *value)
+{
+	char endpoint[XP_ENDPOINT], host[256], port[6];
+	struct in6_addr addr;
+	const char *p;
+
+	if (!value)
+		return 0;
+	if (!strcmp(value, "off"))
+		return 1;
+	if (snprintf(endpoint, sizeof(endpoint), "tcp:%s", value) >= (int)sizeof(endpoint) ||
+	    xp_endpoint(endpoint, host, sizeof(host), port))
+		return 0;
+	if (*value == '[')
+		return inet_pton(AF_INET6, host, &addr) == 1;
+	for (p = host; *p; ) {
+		size_t len = strcspn(p, ".");
+
+		if (!len || len > 63 || *p == '-' || p[len - 1] == '-')
+			return 0;
+		while (len--) {
+			if (!isalnum(*p) && *p != '-')
+				return 0;
+			p++;
+		}
+		if (*p)
+			p++;
+	}
+	return 1;
+}
+
+struct server_setting {
+	const char *key;
+	char *value;
+};
+
+static int read_server(const char *key, const char *value,
+		       const struct config_context *ctx UNUSED, void *data)
+{
+	struct server_setting *setting = data;
+
+	if (strcmp(key, setting->key))
+		return 0;
+	if (!server_ok(value))
+		die(_("invalid protected setting for %s"), key);
+	xsnprintf(setting->value, XP_ENDPOINT, "%s", value);
+	return 0;
+}
+
+void xl_server(const char *key, char out[XP_ENDPOINT])
+{
+	struct server_setting setting = { key, out };
+
+	memcpy(out, "off", 4);
+	git_protected_config(read_server, &setting);
+}
+
+int xl_set_server(struct repository *repo, const char *key, const char *value)
+{
+	char *path;
+	int rc;
+
+	if (!server_ok(value)) {
+		error(_("expected a server as host:port or 'off'"));
+		return 2;
+	}
+	path = git_global_config();
+	if (!path)
+		return 4;
+	rc = repo_config_set_in_file_gently(repo, path, key, NULL, value);
+	free(path);
+	return rc ? 7 : 0;
+}
+
 #define BUNDLE_MAX 1024
 struct enrollment {
 	unsigned char origin[32];
@@ -262,12 +342,13 @@ static int export_bundle(const char *path, struct enrollment *e)
 static int init_hub(const char *origin, const char *endpoint, const char *bundle)
 {
 	char home[XV_PATH], hex[65];
-	unsigned char secret[32], pub[32], project[32], verifier[32];
+	struct xp_device_key *secret = NULL;
+	unsigned char pub[32], project[32], verifier[32];
 	struct enrollment admin = { 0 }, fresh = { 0 };
 	int dir = -1, rc = 4, exists;
-	if (xp_home(home) || xp_load_secret(secret))
+	if (xp_home(home) || xp_device_open(&secret))
 		goto done;
-	xf_public(pub, secret);
+	xp_device_public(pub, secret);
 	xf_sha256(origin, strlen(origin), project);
 	dir = open(home, O_RDONLY | O_CLOEXEC | O_NOFOLLOW | O_DIRECTORY);
 	if (dir < 0 || flock(dir, LOCK_EX))
@@ -308,7 +389,7 @@ static int init_hub(const char *origin, const char *endpoint, const char *bundle
 done:
 	if (dir >= 0)
 		close(dir);
-	xf_wipe(secret, sizeof(secret));
+	xp_device_close(secret);
 	xf_wipe(verifier, sizeof(verifier));
 	xf_wipe(&admin, sizeof(admin));
 	xf_wipe(&fresh, sizeof(fresh));
@@ -318,17 +399,18 @@ static int init_hub(const char *origin, const char *endpoint, const char *bundle
 static int run_hub(const char *listen)
 {
 	struct enrollment admin = { 0 };
-	unsigned char secret[32], pub[32];
+	struct xp_device_key *secret = NULL;
+	unsigned char pub[32];
 	int rc = saved(NULL, &admin, 0);
 	if (!rc)
-		rc = xp_load_secret(secret);
+		rc = xp_device_open(&secret);
 	if (!rc) {
-		xf_public(pub, secret);
+		xp_device_public(pub, secret);
 		rc = memcmp(pub, admin.cfg.server, 32) ? 4 :
 			xh_run(listen, secret, admin.cfg.token, admin.cfg.workspace);
 	}
 	xf_wipe(&admin, sizeof(admin));
-	xf_wipe(secret, sizeof(secret));
+	xp_device_close(secret);
 	return rc;
 }
 
diff --git a/xfile/xflink-config.h b/xfile/core/xflink-config.h
similarity index 57%
rename from xfile/xflink-config.h
rename to xfile/core/xflink-config.h
index 55028700f723267ed21c694fecd655c0e636c3cb..adcc1529ab9368a67283f93dbde8a7b8ed416b83 100644
--- a/xfile/xflink-config.h
+++ b/xfile/core/xflink-config.h
@@ -1,7 +1,10 @@
 /* SPDX-License-Identifier: GPL-2.0-only */
 #ifndef XF_LINK_CONFIG_H
 #define XF_LINK_CONFIG_H
-#include "xfhub.h"
+#include "xfile/transport/xfhub.h"
+struct repository;
+void xl_server(const char *key, char out[XP_ENDPOINT]);
+int xl_set_server(struct repository *, const char *key, const char *value);
 int xl_project(const unsigned char origin[32], const char *worktree, struct xh_config *);
 int xl_admin(int argc, const char **argv, const char *worktree);
 #endif
diff --git a/xfile/xflink-service.c b/xfile/core/xflink-service.c
similarity index 90%
rename from xfile/xflink-service.c
rename to xfile/core/xflink-service.c
index aa1c60679c09d6e0ab81a5aa343e03bdad660a32..dad305676640894bfa3d38c4db08bd798e0ad2c9 100644
--- a/xfile/xflink-service.c
+++ b/xfile/core/xflink-service.c
@@ -1,12 +1,13 @@
 /* SPDX-License-Identifier: GPL-2.0-only */
 #include "git-compat-util.h"
+#include "xfile/vault/xfvault.h"
 #include "lockfile.h"
 #include "parse.h"
 #include "quote.h"
 #include "strbuf.h"
-#include "xflink-service.h"
-#include "xfrpublish.h"
-#include "xflan.h"
+#include "xfile/core/xflink-service.h"
+#include "xfile/transport/xfrpublish.h"
+#include "xfile/transport/xflan.h"
 #include "wrapper.h"
 #include <sys/file.h>
 #ifndef NO_PTHREADS
@@ -236,7 +237,7 @@ static int load_scope(const struct xv_ctx *ctx, const char *policy, const char *
 				return parse_scope(ctx, scope, name, s, automatic);
 			/* Older audience-only marker: selection stored separately. */
 		} else if (rc == 5) {
-			rc = check_legacy_audience(ctx->store, policy_id);
+			rc = check_legacy_audience(xv_store_path(ctx), policy_id);
 			if (rc == 3)
 				error("saved XFile publication has a different device admission policy; confirm the new audience explicitly");
 			if (rc)
@@ -293,7 +294,7 @@ static int private_lock_fd(const char *path)
 
 static int service_file(const struct xv_ctx *ctx)
 {
-	char *path = xstrfmt("%s/link-service", ctx->store);
+	char *path = xstrfmt("%s/link-service", xv_store_path(ctx));
 	int fd = private_lock_fd(path);
 	free(path);
 	return fd;
@@ -390,6 +391,7 @@ static void *watch_stop(void *data)
 int xl_publish(const struct xv_ctx *ctx, const struct xh_config *cfg,
 	       const char *alias, const char *path, int file, int all, int auto_scope, int foreground)
 {
+	struct xv_stream stream = { .view = *ctx, .mode = XV_SERVE };
 	struct scope s = { .path = path, .kind = file ? 'f' : 'd' };
 	struct xh_node online[XP_MAX_PEERS];
 	size_t count;
@@ -404,10 +406,11 @@ int xl_publish(const struct xv_ctx *ctx, const struct xh_config *cfg,
 	/* A change from pinned to unpinned admission requires a fresh selection. */
 	xf_sha256(cfg->allowed, cfg->nr_allowed * 32, digest);
 	xp_hex(digest, 32, policy_id);
-	policy = cfg->git_routes ? xstrfmt("%s/link-git-scope-%s", ctx->store, policy_id) :
-		xstrfmt("%s/link-scope", ctx->store);
-	marker = xstrfmt("%s/link-git-audience", ctx->store);
-	if ((file && (!path || !cfg->git_routes || cfg->nr_allowed != 1)) ||
+	policy = cfg->git_routes ? xstrfmt("%s/link-git-scope-%s", xv_store_path(ctx), policy_id) :
+		xstrfmt("%s/link-scope", xv_store_path(ctx));
+	marker = xstrfmt("%s/link-git-audience", xv_store_path(ctx));
+	if ((cfg->git_routes && !cfg->nr_allowed) ||
+	    (file && (!path || !cfg->git_routes || cfg->nr_allowed != 1)) ||
 	    (auto_scope && !cfg->git_routes)) {
 		rc = 2;
 		goto out;
@@ -445,13 +448,17 @@ int xl_publish(const struct xv_ctx *ctx, const struct xh_config *cfg,
 				automatic = 1;
 				rc = 0;
 			} else {
-				rc = xv_list(ctx, NULL, collect_scope, &s);
+				rc = xv_list_linkable(ctx, collect_scope, &s);
 				if (!rc)
 					rc = select_first_enrolled(&s);
 			}
 		}
 	} else if (!automatic) {
-		rc = xv_list(ctx, NULL, collect_scope, &s);
+		/* Broad selection cannot override an item's private scope. */
+		if (path)
+			rc = xv_list(ctx, NULL, collect_scope, &s);
+		else
+			rc = xv_list_linkable(ctx, collect_scope, &s);
 		if (!rc && !s.nr)
 			rc = 5;
 	}
@@ -462,8 +469,14 @@ int xl_publish(const struct xv_ctx *ctx, const struct xh_config *cfg,
 			rc = 5;
 		}
 	}
+	if (!rc && !s.nr)
+		rc = 5;
 	if (rc)
 		goto out;
+	stream.scope.offers = s.items;
+	stream.scope.count = s.nr;
+	if (cfg->git_routes && cfg->nr_allowed == 1)
+		stream.scope.file_recipient = cfg->allowed[0];
 	if (alias) {
 		if (!xi_alias_ok(alias)) {
 			rc = 2;
@@ -472,20 +485,15 @@ int xl_publish(const struct xv_ctx *ctx, const struct xh_config *cfg,
 		xsnprintf(name, sizeof(name), "%s", alias);
 	}
 	if (cfg->git_routes) {
-		if (!s.nr) {
-			rc = 5;
-			goto out;
-		}
-		{
-			struct activation a = { .marker = marker, .record = STRBUF_INIT };
-			if (!file) {
-				strbuf_addf(&a.record, "%s\n", policy_id);
-				format_scope(&a.record, name, &s, automatic);
-			}
-			rc = xg_publish_service(ctx, cfg, name, s.items, s.nr, fd, foreground,
-						file ? NULL : persist_activation, &a);
-			strbuf_release(&a.record);
+		struct activation a = { .marker = marker, .record = STRBUF_INIT };
+
+		if (!file) {
+			strbuf_addf(&a.record, "%s\n", policy_id);
+			format_scope(&a.record, name, &s, automatic);
 		}
+		rc = xg_publish_service(&stream, cfg, name, s.items, s.nr, fd, foreground,
+					file ? NULL : persist_activation, &a);
+		strbuf_release(&a.record);
 		goto out;
 	}
 	rc = xh_list(cfg, online, &count);
@@ -549,13 +557,13 @@ int xl_publish(const struct xv_ctx *ctx, const struct xh_config *cfg,
 		if (write_in_full(ack[1], "R", 1) != 1)
 			_exit(7);
 		close(ack[1]);
-		_exit(xp_link_serve(ctx, cfg, name, s.items, s.nr));
+		_exit(xp_link_serve(&stream, cfg, name, s.items, s.nr));
 	}
 	if (pthread_create(&watcher, NULL, watch_stop, &fd)) {
 		rc = 7;
 		goto out;
 	}
-	rc = xp_link_serve(ctx, cfg, name, s.items, s.nr);
+	rc = xp_link_serve(&stream, cfg, name, s.items, s.nr);
 	pthread_cancel(watcher);
 	pthread_join(watcher, NULL);
 #else
diff --git a/xfile/xflink-service.h b/xfile/core/xflink-service.h
similarity index 88%
rename from xfile/xflink-service.h
rename to xfile/core/xflink-service.h
index 99cb9c4eba49edc827ad7ee9aca55d899b365158..94461d04d80f72699795ea5d826e949c5d0288ba 100644
--- a/xfile/xflink-service.h
+++ b/xfile/core/xflink-service.h
@@ -1,7 +1,8 @@
 /* SPDX-License-Identifier: GPL-2.0-only */
 #ifndef XF_LINK_SERVICE_H
 #define XF_LINK_SERVICE_H
-#include "xfhub.h"
+#include "xfile/transport/xfhub.h"
+struct xv_ctx;
 /* The worktree store is already private and bound to the enrolled project. */
 int xl_publish(const struct xv_ctx *, const struct xh_config *, const char *alias,
 	       const char *path, int file, int all, int auto_scope, int foreground);
diff --git a/xfile/crypto/noise.h b/xfile/crypto/noise.h
new file mode 100644
index 0000000000000000000000000000000000000000..22bd1a010f374ac51ad27da494145348c2e08da1
--- /dev/null
+++ b/xfile/crypto/noise.h
@@ -0,0 +1,31 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+#ifndef XFILE_NOISE_H
+#define XFILE_NOISE_H
+
+#include <stddef.h>
+#include <stdint.h>
+
+#define XP_FRAME     32768
+/* Distinguish a closed stream from a protocol error or an expired budget. */
+#define XP_IO_CLOSED (-2)
+
+struct xp_session {
+	int fd;
+	/* Optional transport lease. Never serialized or used during handshake. */
+	void *lease;
+	int (*renew)(void *lease);
+	int disconnected;
+	unsigned char send_key[32], recv_key[32], remote[32];
+	uint64_t send_ctr, recv_ctr;
+	int64_t deadline_ms; /* absolute CLOCK_MONOTONIC milliseconds, zero selects a fresh per-frame budget */
+};
+
+int xp_handshake_until(struct xp_session *, int fd, int initiator,
+		       const unsigned char secret[32], const unsigned char responder[32],
+		       const unsigned char workspace[16], int64_t deadline_ms);
+int64_t xp_monotonic_ms(void);
+int xp_pair_io(int fd, void *buf, size_t n, int writing, int64_t deadline);
+int xp_send(struct xp_session *, const void *, size_t);
+int xp_recv(struct xp_session *, void *, size_t, size_t *);
+
+#endif
diff --git a/xfile/xfcrypto.c b/xfile/crypto/xfcrypto.c
similarity index 65%
rename from xfile/xfcrypto.c
rename to xfile/crypto/xfcrypto.c
index e6ca69cae91b9c46c56d3f91cccf68204120993c..23836020e8804029c73889089bcda79480197986 100644
--- a/xfile/xfcrypto.c
+++ b/xfile/crypto/xfcrypto.c
@@ -1,8 +1,8 @@
 /* SPDX-License-Identifier: GPL-2.0-only */
 /* Implementations of the algorithms specified by FIPS 180-4 and RFCs
- * 2104, 5869, 7748 and 8439. Byte encodings are independent of host endian.
+ * 2104, 5869 and 7748. Byte encodings are independent of host endian.
  * No tables are indexed by secret values. */
-#include "xfcrypto.h"
+#include "xfile/crypto/xfcrypto.h"
 
 #include <limits.h>
 #include <string.h>
@@ -77,25 +77,6 @@ static uint32_t read_be32(const unsigned char *p)
 	       ((uint32_t)p[2] << 8) | p[3];
 }
 
-static uint32_t read_le32(const unsigned char *p)
-{
-	return ((uint32_t)p[3] << 24) | ((uint32_t)p[2] << 16) |
-	       ((uint32_t)p[1] << 8) | p[0];
-}
-
-static void write_le32(unsigned char *p, uint32_t x)
-{
-	unsigned i;
-	for (i = 0; i < 4; i++)
-		p[i] = (unsigned char)(x >> (8 * i));
-}
-
-static void write_le64(unsigned char *p, uint64_t x)
-{
-	write_le32(p, (uint32_t)x);
-	write_le32(p + 4, (uint32_t)(x >> 32));
-}
-
 static uint32_t rotr32(uint32_t x, unsigned n)
 {
 	return (x >> n) | (x << (32 - n));
@@ -432,196 +413,3 @@ void xf_public(unsigned char out[32], const unsigned char scalar[32])
 	static const unsigned char base[32] = { 9 };
 	(void)xf_x25519(out, scalar, base);
 }
-
-/* The 20-round IETF ChaCha permutation, counter word 12. */
-static void chacha_quarter(uint32_t *a, uint32_t *b, uint32_t *c, uint32_t *d)
-{
-	*a += *b;
-	*d = rotr32(*d ^ *a, 16);
-	*c += *d;
-	*b = rotr32(*b ^ *c, 20);
-	*a += *b;
-	*d = rotr32(*d ^ *a, 24);
-	*c += *d;
-	*b = rotr32(*b ^ *c, 25);
-}
-
-static void chacha_block(const unsigned char key[32], const unsigned char nonce[12],
-			 uint32_t counter, unsigned char out[64])
-{
-	uint32_t start[16] = { 0x61707865, 0x3320646e, 0x79622d32, 0x6b206574 }, w[16];
-	unsigned i;
-	for (i = 0; i < 8; i++)
-		start[4 + i] = read_le32(key + 4 * i);
-	start[12] = counter;
-	for (i = 0; i < 3; i++)
-		start[13 + i] = read_le32(nonce + 4 * i);
-	memcpy(w, start, sizeof(w));
-	for (i = 0; i < 10; i++) {
-		unsigned j;
-		for (j = 0; j < 4; j++)
-			chacha_quarter(&w[j], &w[4 + j], &w[8 + j], &w[12 + j]);
-		for (j = 0; j < 4; j++)
-			chacha_quarter(&w[j], &w[4 + (j + 1) % 4], &w[8 + (j + 2) % 4], &w[12 + (j + 3) % 4]);
-	}
-	for (i = 0; i < 16; i++)
-		write_le32(out + 4 * i, w[i] + start[i]);
-	xf_wipe(start, sizeof(start));
-	xf_wipe(w, sizeof(w));
-}
-
-static void chacha_encrypt(const unsigned char key[32], const unsigned char nonce[12],
-			   const unsigned char *in, size_t len, unsigned char *out)
-{
-	unsigned char stream[64];
-	uint32_t counter = 1;
-	while (len) {
-		size_t i, n = len < sizeof(stream) ? len : sizeof(stream);
-		chacha_block(key, nonce, counter++, stream);
-		for (i = 0; i < n; i++)
-			out[i] = in[i] ^ stream[i];
-		out += n;
-		in += n;
-		len -= n;
-	}
-	xf_wipe(stream, sizeof(stream));
-}
-
-#define POLY_MASK ((1U << 26) - 1)
-struct poly_state {
-	uint32_t h[5], r[5];
-};
-
-static void poly_digits(uint32_t limbs[5], const unsigned char bytes[16])
-{
-	limbs[0] = read_le32(bytes) & POLY_MASK;
-	limbs[1] = (read_le32(bytes + 3) >> 2) & POLY_MASK;
-	limbs[2] = (read_le32(bytes + 6) >> 4) & POLY_MASK;
-	limbs[3] = (read_le32(bytes + 9) >> 6) & POLY_MASK;
-	limbs[4] = read_le32(bytes + 12) >> 8;
-}
-
-static void poly_full(struct poly_state *s, const unsigned char block[16])
-{
-	uint32_t m[5];
-	uint64_t v[5] = { 0 };
-	unsigned i, j, pass;
-	poly_digits(m, block);
-	m[4] += 1U << 24; /* implicit 1 at bit 128 for each full block */
-	for (i = 0; i < 5; i++)
-		m[i] += s->h[i];
-	for (i = 0; i < 5; i++)
-		for (j = 0; j < 5; j++) {
-			unsigned k = i + j;
-			uint64_t product = (uint64_t)m[i] * s->r[j];
-			if (k >= 5)
-				v[k - 5] += 5 * product;
-			else
-				v[k] += product;
-		}
-	/* 2^130 = 5 mod p. Products fit in 59 bits. */
-	for (pass = 0; pass < 3; pass++) {
-		for (i = 0; i < 4; i++) {
-			v[i + 1] += v[i] >> 26;
-			v[i] &= POLY_MASK;
-		}
-		v[0] += (v[4] >> 26) * 5;
-		v[4] &= POLY_MASK;
-	}
-	for (i = 0; i < 5; i++)
-		s->h[i] = (uint32_t)v[i];
-	xf_wipe(v, sizeof(v));
-}
-
-static void poly_padded(struct poly_state *s, const unsigned char *data, size_t len)
-{
-	while (len >= 16) {
-		poly_full(s, data);
-		data += 16;
-		len -= 16;
-	}
-	if (len) {
-		unsigned char tail[16] = { 0 };
-		memcpy(tail, data, len);
-		poly_full(s, tail);
-	}
-}
-
-static void aead_tag(const unsigned char key[32], const unsigned char nonce[12],
-		     const void *ad, size_t adlen, const void *ct, size_t len,
-		     unsigned char tag[16])
-{
-	unsigned char k[64], sizes[16];
-	struct poly_state s = { { 0 }, { 0 } };
-	uint32_t g[5], packed[4], carry = 5, mask;
-	uint64_t word = 0;
-	unsigned i;
-
-	chacha_block(key, nonce, 0, k);
-	k[3] &= 15;
-	k[7] &= 15;
-	k[11] &= 15;
-	k[15] &= 15;
-	k[4] &= 252;
-	k[8] &= 252;
-	k[12] &= 252;
-	poly_digits(s.r, k);
-	poly_padded(&s, ad, adlen);
-	poly_padded(&s, ct, len);
-	write_le64(sizes, adlen);
-	write_le64(sizes + 8, len);
-	poly_full(&s, sizes);
-	for (i = 0; i < 5; i++) {
-		uint32_t d = s.h[i] + carry;
-		g[i] = d & POLY_MASK;
-		carry = d >> 26;
-	}
-	mask = 0U - carry;
-	for (i = 0; i < 5; i++)
-		s.h[i] = (mask & g[i]) | (~mask & s.h[i]);
-	packed[0] = s.h[0] | s.h[1] << 26;
-	packed[1] = s.h[1] >> 6 | s.h[2] << 20;
-	packed[2] = s.h[2] >> 12 | s.h[3] << 14;
-	packed[3] = s.h[3] >> 18 | s.h[4] << 8;
-	for (i = 0; i < 4; i++) {
-		word = (word >> 32) + (uint64_t)packed[i] + read_le32(k + 16 + 4 * i);
-		write_le32(tag + 4 * i, (uint32_t)word);
-	}
-	xf_wipe(k, sizeof(k));
-	xf_wipe(&s, sizeof(s));
-	xf_wipe(packed, sizeof(packed));
-	xf_wipe(g, sizeof(g));
-}
-
-int xf_seal(const unsigned char key[32], const unsigned char nonce[12],
-	    const void *ad, size_t adlen, const void *plain, size_t len,
-	    void *cipher, unsigned char tag[16])
-{
-#if SIZE_MAX > UINT64_C(64) * UINT32_MAX
-	if (len > UINT64_C(64) * UINT32_MAX)
-		return -1;
-#endif
-	chacha_encrypt(key, nonce, plain, len, cipher);
-	aead_tag(key, nonce, ad, adlen, cipher, len, tag);
-	return 0;
-}
-
-int xf_open(const unsigned char key[32], const unsigned char nonce[12],
-	    const void *ad, size_t adlen, const void *cipher, size_t len,
-	    const unsigned char tag[16], void *plain)
-{
-	unsigned char expected[16];
-	unsigned i, diff = 0;
-#if SIZE_MAX > UINT64_C(64) * UINT32_MAX
-	if (len > UINT64_C(64) * UINT32_MAX)
-		return -1;
-#endif
-	aead_tag(key, nonce, ad, adlen, cipher, len, expected);
-	for (i = 0; i < 16; i++)
-		diff |= tag[i] ^ expected[i];
-	xf_wipe(expected, sizeof(expected));
-	if (diff)
-		return -1;
-	chacha_encrypt(key, nonce, cipher, len, plain);
-	return 0;
-}
diff --git a/xfile/xfcrypto.h b/xfile/crypto/xfcrypto.h
similarity index 100%
rename from xfile/xfcrypto.h
rename to xfile/crypto/xfcrypto.h
diff --git a/xfile/xfnoise.c b/xfile/crypto/xfnoise.c
similarity index 79%
rename from xfile/xfnoise.c
rename to xfile/crypto/xfnoise.c
index 82f8ec8a990d0df2b5d75ef668b50a463d9c9e2e..5c99f6512098070ee69205881ab28c53da11613e 100644
--- a/xfile/xfnoise.c
+++ b/xfile/crypto/xfnoise.c
@@ -3,7 +3,11 @@
 #ifndef _POSIX_C_SOURCE
 # define _POSIX_C_SOURCE 200809L
 #endif
-#include "xfpeer_int.h"
+#if defined(__APPLE__) && !defined(_DARWIN_C_SOURCE)
+# define _DARWIN_C_SOURCE 1
+#endif
+#include "xfile/crypto/noise.h"
+#include "xfile/crypto/xfcrypto.h"
 #include <string.h>
 #include <errno.h>
 #include <sys/socket.h>
@@ -39,8 +43,10 @@ int xp_pair_io(int fd, void *buf, size_t n, int writing, int64_t deadline)
 			ready = poll(&pf, 1, left > INT_MAX ? INT_MAX : (int)left);
 			if (ready < 0 && errno == EINTR)
 				continue;
-			if (ready <= 0 || !(pf.revents & pf.events))
+			if (ready <= 0)
 				return -1;
+			if (!(pf.revents & pf.events))
+				return (pf.revents & POLLHUP) ? XP_IO_CLOSED : -1;
 			flags = MSG_DONTWAIT;
 		}
 		k = writing ? send(fd, p, n, flags | MSG_NOSIGNAL) : recv(fd, p, n, flags);
@@ -48,26 +54,50 @@ int xp_pair_io(int fd, void *buf, size_t n, int writing, int64_t deadline)
 			continue;
 		if (k < 0 && errno == EINTR)
 			continue;
-		if (k <= 0)
+		if (!k || (k < 0 && (errno == ECONNRESET || errno == EPIPE ||
+				     errno == ENOTCONN)))
+			return XP_IO_CLOSED;
+		if (k < 0)
 			return -1;
 		p += k;
 		n -= (size_t)k;
 	}
 	return 0;
 }
+/* A peer cannot extend a frame by trickling one byte per socket timeout.
+ * An explicit invitation or control deadline already covers multiple frames. */
+static int64_t frame_deadline(const struct xp_session *s)
+{
+	int64_t now;
+
+	if (s->deadline_ms)
+		return s->deadline_ms;
+	now = xp_monotonic_ms();
+	return now < 0 ? -1 : now + 15000;
+}
+
+static int session_io(struct xp_session *s, int rc)
+{
+	if (rc == XP_IO_CLOSED)
+		s->disconnected = 1;
+	return rc;
+}
+
 static int frame_out(struct xp_session *s, const void *msg, size_t n)
 {
 	unsigned char size[2] = { (unsigned char)(n >> 8), (unsigned char)n };
-	return xp_pair_io(s->fd, size, 2, 1, s->deadline_ms) ||
-	       xp_pair_io(s->fd, (void *)msg, n, 1, s->deadline_ms);
+	int64_t deadline = frame_deadline(s);
+	return session_io(s, xp_pair_io(s->fd, size, 2, 1, deadline)) ||
+	       session_io(s, xp_pair_io(s->fd, (void *)msg, n, 1, deadline));
 }
 static int frame_in(struct xp_session *s, void *msg, size_t capacity, size_t *size)
 {
 	unsigned char h[2];
-	if (xp_pair_io(s->fd, h, 2, 0, s->deadline_ms))
+	int64_t deadline = frame_deadline(s);
+	if (session_io(s, xp_pair_io(s->fd, h, 2, 0, deadline)))
 		return -1;
 	*size = ((size_t)h[0] << 8) | h[1];
-	return *size > capacity || xp_pair_io(s->fd, msg, *size, 0, s->deadline_ms);
+	return *size > capacity || session_io(s, xp_pair_io(s->fd, msg, *size, 0, deadline));
 }
 /* Handshake mix inputs are bounded by the encrypted static key (48 bytes). */
 static void mix_hash(struct handshake *s, const void *p, size_t len)
@@ -115,7 +145,7 @@ int xp_handshake_until(struct xp_session *s, int fd, int initiator, const unsign
 	int rc = 6;
 	memset(s, 0, sizeof(*s));
 	s->fd = fd;
-	s->deadline_ms = deadline;
+	s->deadline_ms = deadline ? deadline : frame_deadline(s);
 	memcpy(prologue, label, sizeof(label) - 1);
 	memcpy(prologue + sizeof(label) - 1, workspace, 16);
 	memset(h.h, 0, 32);
@@ -161,18 +191,16 @@ int xp_handshake_until(struct xp_session *s, int fd, int initiator, const unsign
 		goto done;
 	memcpy(s->send_key, keys + (initiator ? 0 : 32), 32);
 	memcpy(s->recv_key, keys + (initiator ? 32 : 0), 32);
+	s->deadline_ms = deadline;
 	rc = 0;
 done:
+	if (rc)
+		xf_wipe(s, sizeof(*s));
 	xf_wipe(&h, sizeof(h));
 	xf_wipe(eph, 32);
 	xf_wipe(keys, 64);
 	return rc;
 }
-int xp_handshake(struct xp_session *s, int fd, int initiator, const unsigned char secret[32],
-		 const unsigned char responder[32], const unsigned char workspace[16])
-{
-	return xp_handshake_until(s, fd, initiator, secret, responder, workspace, 0);
-}
 
 static void put_nonce(unsigned char nonce[12], uint64_t ctr)
 {
@@ -185,7 +213,8 @@ int xp_send(struct xp_session *s, const void *data, size_t len)
 {
 	unsigned char nonce[12], wire[XP_FRAME + 1 + 16];
 	int rc;
-	if (len > XP_FRAME + 1 || s->send_ctr == UINT64_MAX)
+	if ((s->renew && session_io(s, s->renew(s->lease))) ||
+	    len > XP_FRAME + 1 || s->send_ctr == UINT64_MAX)
 		return 6;
 	put_nonce(nonce, s->send_ctr++);
 	rc = xf_seal(s->send_key, nonce, NULL, 0, data, len, wire, wire + len);
@@ -197,7 +226,8 @@ int xp_recv(struct xp_session *s, void *msg, size_t cap, size_t *len)
 {
 	unsigned char nonce[12], wire[XP_FRAME + 1 + 16];
 	size_t n;
-	if (frame_in(s, wire, sizeof(wire), &n) || n < 16 || n - 16 > cap ||
+	if ((s->renew && session_io(s, s->renew(s->lease))) ||
+	    frame_in(s, wire, sizeof(wire), &n) || n < 16 || n - 16 > cap ||
 	    s->recv_ctr == UINT64_MAX)
 		return 6;
 	put_nonce(nonce, s->recv_ctr++);
diff --git a/xfile/crypto/xfopenssl.c b/xfile/crypto/xfopenssl.c
new file mode 100644
index 0000000000000000000000000000000000000000..90e55818134243d30b1e9cac9fec22b2dbb8d261
--- /dev/null
+++ b/xfile/crypto/xfopenssl.c
@@ -0,0 +1,63 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+/* Optional RFC 8439 backend, private to the device process. */
+#include "xfile/crypto/xfcrypto.h"
+#include <limits.h>
+#include <string.h>
+#include <openssl/evp.h>
+
+#if OPENSSL_VERSION_NUMBER < 0x30000000L
+#error XFile requires OpenSSL 3 or later for the EVP backend
+#endif
+
+static int aead(const unsigned char key[32], const unsigned char nonce[12],
+		const void *ad, size_t adlen, const void *in, size_t len,
+		void *out, unsigned char tag[16], int encrypt)
+{
+	EVP_CIPHER_CTX *ctx;
+	unsigned char *tmp;
+	int n = 0, final, rc = -1;
+
+	if (len > INT_MAX || adlen > INT_MAX)
+		return -1;
+	ctx = EVP_CIPHER_CTX_new();
+	if (!ctx)
+		return -1;
+	/* Keep unverified bytes private, including for in-place opens. */
+	tmp = OPENSSL_malloc(len + EVP_MAX_BLOCK_LENGTH);
+	if (!tmp ||
+	    EVP_CipherInit_ex(ctx, EVP_chacha20_poly1305(), NULL, key, nonce, encrypt) != 1 ||
+	    (!encrypt && EVP_CIPHER_CTX_ctrl(ctx, EVP_CTRL_AEAD_SET_TAG, 16, tag) != 1))
+		goto out;
+	if (adlen && EVP_CipherUpdate(ctx, NULL, &n, ad, (int)adlen) != 1)
+		goto out;
+	n = 0;
+	if ((len && EVP_CipherUpdate(ctx, tmp, &n, in, (int)len) != 1) ||
+	    EVP_CipherFinal_ex(ctx, tmp + n, &final) != 1 ||
+	    (size_t)n + final != len ||
+	    (encrypt && EVP_CIPHER_CTX_ctrl(ctx, EVP_CTRL_AEAD_GET_TAG, 16, tag) != 1))
+		goto out;
+	if (len)
+		memcpy(out, tmp, len);
+	rc = 0;
+out:
+	OPENSSL_clear_free(tmp, len + EVP_MAX_BLOCK_LENGTH);
+	EVP_CIPHER_CTX_free(ctx);
+	return rc;
+}
+
+int xf_seal(const unsigned char key[32], const unsigned char nonce[12],
+	    const void *ad, size_t adlen, const void *plain, size_t len,
+	    void *cipher, unsigned char tag[16])
+{
+	return aead(key, nonce, ad, adlen, plain, len, cipher, tag, 1);
+}
+
+int xf_open(const unsigned char key[32], const unsigned char nonce[12],
+	    const void *ad, size_t adlen, const void *cipher, size_t len,
+	    const unsigned char tag[16], void *plain)
+{
+	unsigned char expected[16];
+
+	memcpy(expected, tag, sizeof(expected));
+	return aead(key, nonce, ad, adlen, cipher, len, plain, expected, 0);
+}
diff --git a/xfile/crypto/xfportable.c b/xfile/crypto/xfportable.c
new file mode 100644
index 0000000000000000000000000000000000000000..ad0c1be643ebb066e8203dce2c8ac237c1cd9527
--- /dev/null
+++ b/xfile/crypto/xfportable.c
@@ -0,0 +1,221 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+/* Portable RFC 8439 backend. */
+#include "xfile/crypto/xfcrypto.h"
+#include <string.h>
+
+static uint32_t rotr32(uint32_t x, unsigned n)
+{
+	return (x >> n) | (x << (32 - n));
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
diff --git a/xfile/identity/device-key.h b/xfile/identity/device-key.h
new file mode 100644
index 0000000000000000000000000000000000000000..8e8bdf04058d159dfc546f2a14f4c429fc951823
--- /dev/null
+++ b/xfile/identity/device-key.h
@@ -0,0 +1,26 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+#ifndef XFILE_DEVICE_KEY_H
+#define XFILE_DEVICE_KEY_H
+
+#include <stdint.h>
+
+struct xp_device_key;
+struct xp_session;
+
+/*
+ * Only Identity reads and owns the long-lived device secret. On failure
+ * *out is NULL. Workers borrow a read-only handle until they have joined.
+ * A child forked after unlock releases its own inherited copy before exit.
+ */
+int xp_device_open(struct xp_device_key **out);
+void xp_device_close(struct xp_device_key *key);
+void xp_device_public(unsigned char out[32], const struct xp_device_key *key);
+void xp_device_lease_id(const struct xp_device_key *key, unsigned char out[32]);
+int xp_device_shared(unsigned char out[32], const struct xp_device_key *key,
+		     const unsigned char peer[32]);
+int xp_device_handshake(struct xp_session *session, int fd, int initiator,
+			const struct xp_device_key *key,
+			const unsigned char responder[32],
+			const unsigned char workspace[16], int64_t deadline_ms);
+
+#endif
diff --git a/xfile/identity/identity.c b/xfile/identity/identity.c
new file mode 100644
index 0000000000000000000000000000000000000000..e30d7bfe91e2a73cc89f054baad16b2d9b929496
--- /dev/null
+++ b/xfile/identity/identity.c
@@ -0,0 +1,271 @@
+#include "git-compat-util.h"
+#include "abspath.h"
+#include "config.h"
+#include "lockfile.h"
+#include "path.h"
+#include "repository.h"
+#include "strbuf.h"
+#include "xfile/core/core.h"
+#include "xfile/identity/identity.h"
+#include "xfile/identity/profile.h"
+#include "xfile/crypto/xfcrypto.h"
+
+static int same_or_below(const char *path, const char *root)
+{
+	size_t n = strlen(root);
+	return !strncmp(path, root, n) && (path[n] == '/' || !path[n] || (n == 1 && root[0] == '/'));
+}
+
+/* A worktree can be removed and another repository cloned at the same path.
+ * Keep its random local instance outside every Git object and ref. Use a
+ * separate domain-bound digest for the workspace profile and exact origin. */
+int xfile_local_record(struct repository *r, const char *name, int create,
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
+		    st.st_nlink != 1 || (st.st_mode & 022) || st.st_size != 32)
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
+int xfile_check_binding(struct repository *r, const char *root, int network)
+{
+	unsigned char workspace[16], digest[32], stored[32];
+	int rc;
+	if (!network) {
+		rc = xfile_local_record(r, "xfile-binding", 0, NULL, stored);
+		if (rc == 5)
+			return 0;
+		if (rc)
+			return rc;
+	}
+	if (xp_workspace(root, workspace) || binding_digest(r, workspace, digest))
+		return 4;
+	return xfile_local_record(r, "xfile-binding", network, digest, stored);
+}
+
+/* Check all effective locations before creating even the first credential.
+ * An external vault never makes it safe to put the identity in a checkout. */
+static int overlaps_dir(const char *a, const char *b)
+{
+	return same_or_below(a, b) || same_or_below(b, a);
+}
+
+int xfile_device_paths(struct repository *r, struct strbuf *store)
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
+	if (!strbuf_realpath_forgiving(&unlock, key, 0) ||
+	    overlaps_dir(unlock.buf, state.buf) ||
+	    overlaps_dir(unlock.buf, vault.buf))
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
+			    overlaps_dir(unlock.buf, boundary.buf))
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
+int xfile_prepare_device(struct repository *r, int legacy_local)
+{
+	unsigned char instance[32];
+	int rc = r ? xfile_local_record(r, "xfile-instance", 0, NULL, instance) : 5;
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
+int xfile_link_binding(struct repository *r, const char *record,
+			const unsigned char *workspace, int create)
+{
+	unsigned char digest[32], stored[32];
+	int rc = xfile_local_record(r, record, 0, NULL, stored);
+	if (!create && rc == 5)
+		return 0;
+	if ((rc && rc != 5) || !workspace || binding_digest(r, workspace, digest))
+		return 4;
+	return xfile_local_record(r, record, create, digest, stored);
+}
+
+int xfile_device_action(struct repository *repo, enum xfile_device_action action,
+			const char *path)
+{
+	struct strbuf store = STRBUF_INIT;
+	int rc;
+
+	if ((action == XFILE_IMPORT_PROFILE || action == XFILE_CHECK_PROFILE) && !path)
+		return 2;
+
+	rc = xfile_device_paths(repo, &store);
+	strbuf_release(&store);
+	if (rc)
+		return rc;
+
+	rc = xfile_prepare_device(repo, 0);
+	if (rc)
+		return rc;
+	switch (action) {
+	case XFILE_SHOW_IDENTITY:
+		return xp_ident(0);
+	case XFILE_CHECK_PROFILE:
+	case XFILE_IMPORT_PROFILE:
+		return xp_config(path, action == XFILE_IMPORT_PROFILE);
+	default:
+		return 2;
+	}
+}
+
+static int resolve_keys(const struct xp_profile *profile,
+			const char *const *names, size_t nr,
+			unsigned char keys[][32])
+{
+	size_t i, j;
+
+	for (i = 0; i < nr; i++) {
+		if (!names[i] || !*names[i])
+			return XFILE_INVALID;
+		for (j = 0; j < profile->count; j++)
+			if (!strcmp(names[i], profile->nodes[j].alias))
+				break;
+		if (j == profile->count)
+			return XFILE_IDENTITY;
+		memcpy(keys[i], profile->nodes[j].pub, 32);
+		for (j = 0; j < i; j++)
+			if (!memcmp(keys[i], keys[j], 32))
+				return XFILE_INVALID;
+	}
+	return 0;
+}
+
+int xfile_resolve_grants(struct repository *repo, const char *root,
+			 const char *const *to, size_t nr, unsigned char acl[][32],
+			 const char *const *via, size_t nvia, unsigned char delegates[][32])
+{
+	struct xp_profile profile;
+	int rc;
+
+	if (nr > XV_ACL || nvia > XV_ACL || (nr && (!to || !acl)) ||
+	    (nvia && (!via || !delegates)))
+		return XFILE_INVALID;
+	if (!nr && !nvia)
+		return xfile_check_binding(repo, root, 0);
+
+	/* A concurrent import must not mix identities from two profiles. */
+	if (xp_load_profile(&profile) || strcmp(root, profile.root))
+		return XFILE_IDENTITY;
+	rc = resolve_keys(&profile, to, nr, acl);
+	if (!rc)
+		rc = resolve_keys(&profile, via, nvia, delegates);
+	if (rc)
+		return rc;
+	for (size_t i = 0; nr && i < nvia; i++) {
+		size_t j;
+
+		for (j = 0; j < nr; j++)
+			if (!memcmp(delegates[i], acl[j], 32))
+				break;
+		if (j == nr)
+			return XFILE_INVALID;
+	}
+	return xfile_link_binding(repo, "xfile-binding", profile.workspace, 1);
+}
diff --git a/xfile/identity/identity.h b/xfile/identity/identity.h
new file mode 100644
index 0000000000000000000000000000000000000000..0726774ed60253c7275f42de9b116396e60263a1
--- /dev/null
+++ b/xfile/identity/identity.h
@@ -0,0 +1,49 @@
+#ifndef XFILE_IDENTITY_H
+#define XFILE_IDENTITY_H
+
+#include "xfile/core/item.h"
+
+struct repository;
+struct strbuf;
+
+/* Check all effective paths before initializing or unlocking a device. */
+int xfile_device_paths(struct repository *repo, struct strbuf *store);
+int xfile_prepare_device(struct repository *repo, int legacy_local);
+
+/*
+ * Read a 32-byte worktree record, optionally creating it. Missing records
+ * return 5. Require an exact match when expected is non-NULL.
+ */
+int xfile_local_record(struct repository *repo, const char *name, int create,
+		       const unsigned char *expected, unsigned char value[32]);
+int xfile_check_binding(struct repository *repo, const char *root, int network);
+int xfile_link_binding(struct repository *repo, const char *record,
+		       const unsigned char *workspace, int create);
+
+enum xfile_device_action {
+	XFILE_SHOW_IDENTITY,
+	XFILE_CHECK_PROFILE,
+	XFILE_IMPORT_PROFILE,
+};
+
+int xfile_device_action(struct repository *repo, enum xfile_device_action action,
+			const char *path);
+
+/* Resolve public aliases before installing protection. A delegate must
+ * also be a recipient when replacing the ACL in the same request. */
+int xfile_resolve_grants(struct repository *repo, const char *root,
+			 const char *const *to, size_t nr, unsigned char acl[][32],
+			 const char *const *via, size_t nvia, unsigned char delegates[][32]);
+
+/* Device operations implemented by xfprofile.c. */
+int xp_pin_state_path(char out[XV_PATH]);
+int xp_state_path(char out[XV_PATH]);
+int xp_file_path(char out[XV_PATH]);
+int xp_bootstrap(int allow_new);
+int xp_legacy_local(void);
+int xp_wrap(unsigned char out[32]);
+int xp_validate_recipient(const unsigned char key[32]);
+int xp_check_root(const char *root);
+int xp_workspace(const char *root, unsigned char out[16]);
+
+#endif
diff --git a/xfile/identity/profile.h b/xfile/identity/profile.h
new file mode 100644
index 0000000000000000000000000000000000000000..ba053793b85c59570691f8fb8e8878850750e1a5
--- /dev/null
+++ b/xfile/identity/profile.h
@@ -0,0 +1,40 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+#ifndef XFILE_PROFILE_H
+#define XFILE_PROFILE_H
+
+#include "xfile/identity/identity.h"
+
+#define XP_MAX_PEERS 64
+#define XP_ENDPOINT  512
+#define XP_ALIAS     64
+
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
+	const char *turn; /* Borrowed protected setting, never serialized. */
+	int pair_existing; /* Local snapshot flag, never serialized. */
+};
+
+void xp_hex(const unsigned char *, size_t, char *);
+int xp_device_name(char name[XP_ALIAS]);
+int xp_load_profile(struct xp_profile *);
+
+int xp_turn_key(const char *server, char user[128], char realm[128], unsigned char key[32]);
+int xp_ident(int init);
+int xp_config(const char *path, int save);
+int xp_home(char out[XV_PATH]);
+int xp_decode_hex(const char *, unsigned char *, size_t);
+int xp_endpoint(const char *value, char *host, size_t hostcap, char port[6]);
+
+#endif
diff --git a/xfile/xfpair-store.h b/xfile/identity/xfpair-store.h
similarity index 96%
rename from xfile/xfpair-store.h
rename to xfile/identity/xfpair-store.h
index 2790a19c26f5f1b6d8331016b9f881c7425a17da..40383fac3d9875a9dbb0c30c2034842e33512f63 100644
--- a/xfile/xfpair-store.h
+++ b/xfile/identity/xfpair-store.h
@@ -1,7 +1,7 @@
 /* SPDX-License-Identifier: GPL-2.0-only */
 #ifndef XF_PAIR_STORE_H
 #define XF_PAIR_STORE_H
-#include "xfpeer_int.h"
+#include "xfile/identity/profile.h"
 
 /* Preparing a profile is read-only. A NULL workspace proposes a new sender
  * workspace only when this checkout has no profile. An existing profile wins
diff --git a/xfile/xfprofile.c b/xfile/identity/xfprofile.c
similarity index 83%
rename from xfile/xfprofile.c
rename to xfile/identity/xfprofile.c
index a4f08778450ffaaee494df635ab6cd69e54cddc8..2cc411d1854c535bc58dc5f038568f8cc772c084 100644
--- a/xfile/xfprofile.c
+++ b/xfile/identity/xfprofile.c
@@ -1,6 +1,8 @@
-#include "posix-dir.h"
-#include "xfpair-store.h"
-#include "xfkeychain.h"
+#include "xfile/core/posix-dir.h"
+#include "xfile/identity/xfpair-store.h"
+#include "xfile/identity/device-key.h"
+#include "xfile/crypto/noise.h"
+#include "xfile/crypto/xfcrypto.h"
 #include <dirent.h>
 #include <stdio.h>
 #include <stdlib.h>
@@ -214,61 +216,23 @@ static int in_tree(const char *path, const char *root)
 static int read_exact(int fd, unsigned char *out, size_t n)
 {
 	unsigned char end;
-	ssize_t k;
-	while (n) {
-		k = read(fd, out, n);
-		if (k < 0 && errno == EINTR)
-			continue;
-		if (k <= 0)
-			return 4;
-		out += k;
-		n -= (size_t)k;
-	}
-	do {
-		k = read(fd, &end, 1);
-	} while (k < 0 && errno == EINTR);
-	return k != 0 ? 4 : 0;
-}
-enum wrap_backend { WRAP_FILE, WRAP_KEYCHAIN, WRAP_INVALID };
 
-static enum wrap_backend wrap_backend(void)
-{
-	const char *value = getenv("XFILE_UNLOCK_BACKEND");
-	char home[XV_PATH], path[XV_PATH];
-	int n, exists;
-	if (value) {
-		if (!strcmp(value, "file"))
-			return WRAP_FILE;
-		if (!strcmp(value, "keychain") && xk_supported())
-			return WRAP_KEYCHAIN;
-		return WRAP_INVALID;
-	}
-	if (getenv("XFILE_UNLOCK_FILE"))
-		return WRAP_FILE;
-	if (xp_state_path(home))
-		return WRAP_INVALID;
-	n = snprintf(path, sizeof(path), "%s/keychain-id", home);
-	if (n < 0 || n >= (int)sizeof(path) || (exists = presence(path)) < 0)
-		return WRAP_INVALID;
-	if (exists)
-		return xk_supported() ? WRAP_KEYCHAIN : WRAP_INVALID;
-	if (!xk_supported())
-		return WRAP_FILE;
-	if (user_path(path, NULL, ".xfile-device-unlock") || (exists = presence(path)) < 0)
-		return WRAP_INVALID;
-	return exists ? WRAP_FILE : WRAP_KEYCHAIN;
+	if (read_in_full(fd, out, n) != (ssize_t)n)
+		return 4;
+	return read_in_full(fd, &end, 1) ? 4 : 0;
 }
 
 int xp_file_path(char out[XV_PATH])
 {
-	enum wrap_backend backend = wrap_backend();
-	const char *file = getenv("XFILE_UNLOCK_FILE");
-	out[0] = 0;
-	if (backend == WRAP_INVALID)
+	const char *backend = getenv("XFILE_UNLOCK_BACKEND");
+
+	/* Never silently change an explicitly selected legacy backend. */
+	if (backend && strcmp(backend, "file")) {
+		fputs("xfile: only file unlock is supported. Restore the original "
+		      "unlock file before selecting file mode.\n", stderr);
 		return 4;
-	if (backend == WRAP_KEYCHAIN && !file)
-		return 0;
-	return user_path(out, file, ".xfile-device-unlock");
+	}
+	return user_path(out, getenv("XFILE_UNLOCK_FILE"), ".xfile-device-unlock");
 }
 
 /* Read only the complete, private, single-link file owned by this account. */
@@ -277,7 +241,7 @@ static int raw_from_file(const char *home, unsigned char key[32])
 	char path[XV_PATH], canonical[XV_PATH];
 	struct stat sb;
 	int fd, rc = 4;
-	if (xp_file_path(path) || !*path || !realpath(path, canonical) ||
+	if (xp_file_path(path) || !realpath(path, canonical) ||
 	    strcmp(canonical, path) || in_tree(canonical, home))
 		return rc;
 	fd = open(path, O_RDONLY | O_CLOEXEC | O_NOFOLLOW | O_NONBLOCK);
@@ -288,6 +252,61 @@ static int raw_from_file(const char *home, unsigned char key[32])
 	return rc;
 }
 
+/* The TURN credential is separate from the device identity. Pin both the
+ * server and realm before sending a username or an authenticated request. */
+int xp_turn_key(const char *server, char user[128], char realm[128], unsigned char key[32])
+{
+	char home[XV_PATH], data[1024], *field[4], *next = data;
+	struct xf_sha256_ctx hash;
+	int dir, fd, rc = 4;
+	ssize_t n;
+
+	if (xp_home(home))
+		return 4;
+	dir = open(home, O_RDONLY | O_CLOEXEC | O_DIRECTORY | O_NOFOLLOW);
+	if (dir < 0)
+		return 4;
+	fd = openat(dir, "turn", O_RDONLY | O_NONBLOCK | O_NOFOLLOW | O_CLOEXEC);
+	close(dir);
+	if (fd < 0)
+		return 4;
+	if (!private_fd(fd, 0))
+		goto out;
+	n = read_in_full(fd, data, sizeof(data));
+	if (n <= 0 || (size_t)n == sizeof(data) || memchr(data, 0, n))
+		goto out;
+	data[n] = 0;
+	for (size_t i = 0; i < ARRAY_SIZE(field); i++) {
+		char *end = strchr(next, '\n');
+
+		if (!end || end == next || (i && end - next >= 128))
+			goto out;
+		for (char *p = next; p < end; p++)
+			if (*p < '!' || *p > '~' || (i == 2 && *p == ':'))
+				goto out;
+		field[i] = next;
+		*end = 0;
+		next = end + 1;
+	}
+	if (*next || strcmp(server, field[0]))
+		goto out;
+	memcpy(realm, field[1], strlen(field[1]) + 1);
+	memcpy(user, field[2], strlen(field[2]) + 1);
+	xf_sha256_init(&hash);
+	xf_sha256_update(&hash, user, strlen(user));
+	xf_sha256_update(&hash, ":", 1);
+	xf_sha256_update(&hash, realm, strlen(realm));
+	xf_sha256_update(&hash, ":", 1);
+	xf_sha256_update(&hash, field[3], strlen(field[3]));
+	xf_sha256_final(&hash, key);
+	xf_wipe(&hash, sizeof(hash));
+	rc = 0;
+out:
+	xf_wipe(data, sizeof(data));
+	close(fd);
+	return rc;
+}
+
 static int derive_wrap(const unsigned char raw[32], unsigned char out[32])
 {
 	static const char domain[] = "git-xfile/3/local-wrap";
@@ -326,19 +345,6 @@ void xp_hex(const unsigned char *b, size_t len, char *out)
 	}
 	out[len * 2] = 0;
 }
-static int write_all(int fd, const unsigned char *p, size_t n)
-{
-	while (n) {
-		ssize_t k = write(fd, p, n);
-		if (k < 0 && errno == EINTR)
-			continue;
-		if (k <= 0)
-			return -1;
-		p += k;
-		n -= (size_t)k;
-	}
-	return 0;
-}
 /* Publish a complete, single-link inode without replacing a concurrently
  * created destination. Linux and macOS keep that invariant even on a crash
  * between publishing the file and cleaning up the temporary name. */
@@ -357,8 +363,7 @@ static int publish_new(int dir, const char *tmp, const char *name)
  * replaces an existing identity, including after concurrent initialization. */
 static int write_private_at(int dir, const char *name, const void *buf, size_t n, int replace)
 {
-	const char *prefix = !strcmp(name, "identity") || !strcmp(name, "keychain-id") ?
-			     ".xfile-init-" : ".xfile-";
+	const char *prefix = !strcmp(name, "identity") ? ".xfile-init-" : ".xfile-";
 	char tmp[32], hex[17];
 	unsigned char rnd[8];
 	int fd, rc = 7;
@@ -368,7 +373,7 @@ static int write_private_at(int dir, const char *name, const void *buf, size_t n
 	snprintf(tmp, sizeof(tmp), "%s%s", prefix, hex);
 	fd = openat(dir, tmp, O_CREAT | O_EXCL | O_WRONLY | O_CLOEXEC | O_NOFOLLOW, 0600);
 	if (fd >= 0) {
-		int ok = !fchmod(fd, 0600) && !write_all(fd, buf, n) && !fsync(fd);
+		int ok = !fchmod(fd, 0600) && write_in_full(fd, buf, n) >= 0 && !fsync(fd);
 		if (close(fd))
 			ok = 0;
 		if (ok) {
@@ -385,19 +390,6 @@ static int write_private_at(int dir, const char *name, const void *buf, size_t n
 	return rc;
 }
 
-static int write_private(const char *name, const void *buf, size_t n, int replace)
-{
-	char home[XV_PATH];
-	int dir, rc = 4;
-	if (xp_home(home))
-		return 4;
-	dir = open(home, O_RDONLY | O_DIRECTORY | O_CLOEXEC | O_NOFOLLOW);
-	if (private_fd(dir, 1))
-		rc = write_private_at(dir, name, buf, n, replace);
-	if (dir >= 0)
-		close(dir);
-	return rc;
-}
 static int read_local(const char *name)
 {
 	char home[XV_PATH];
@@ -420,30 +412,7 @@ static int read_local(const char *name)
 }
 static const unsigned char identity_label[] = "xfile/3/identity";
 
-/* A copy of this random public identifier can be backed up with XFILE_HOME.
- * Its Keychain item is access-controlled separately by macOS. */
-static int account_name(int create, char account[33])
-{
-	unsigned char id[16];
-	int fd, rc;
-	if (create) {
-		if (xf_random(id, sizeof(id)))
-			return 4;
-		rc = write_private("keychain-id", id, sizeof(id), 0);
-		if (rc && rc != 3)
-			return rc;
-	}
-	fd = read_local("keychain-id");
-	if (fd < 0)
-		return 4;
-	rc = read_exact(fd, id, sizeof(id));
-	close(fd);
-	if (!rc)
-		xp_hex(id, sizeof(id), account);
-	return rc;
-}
-
-/* A process can stop before publishing its first identity or Keychain ID.
+/* A process can stop before publishing its first identity.
  * An unpublished temporary inode is not evidence of an established vault.
  * Never discard unfamiliar files or follow a temporary entry's symlink. */
 static int init_temporary(int dir, const char *name)
@@ -477,7 +446,7 @@ static int state_is_fresh(const char *home)
 			break;
 		}
 		if (strcmp(entry->d_name, ".") && strcmp(entry->d_name, "..") &&
-		    strcmp(entry->d_name, "keychain-id") && !init_temporary(dirfd(dir), entry->d_name)) {
+		    !init_temporary(dirfd(dir), entry->d_name)) {
 			fresh = 0;
 			break;
 		}
@@ -488,42 +457,12 @@ static int state_is_fresh(const char *home)
 
 int xp_wrap(unsigned char out[32])
 {
-	enum wrap_backend backend = wrap_backend();
 	unsigned char key[32] = { 0 };
-	char home[XV_PATH], account[33];
+	char home[XV_PATH];
 	int rc = 4;
-	if (!xp_home(home)) {
-		if (backend == WRAP_FILE)
-			rc = raw_from_file(home, key);
-		else if (backend == WRAP_KEYCHAIN && !getenv("XFILE_UNLOCK_FILE") &&
-			 !account_name(0, account) && xk_read(account, key) == XK_OK)
-			rc = 0;
-	}
-	if (!rc)
-		rc = derive_wrap(key, out);
-	xf_wipe(key, sizeof(key));
-	return rc;
-}
 
-/* Never overwrite an existing or inaccessible Keychain item. */
-static int prepare_keychain(const char *home)
-{
-	char account[33];
-	unsigned char key[32];
-	enum xk_result state;
-	int rc = 4;
-	if (getenv("XFILE_UNLOCK_FILE"))
-		return rc;
-	if (account_name(0, account) && (!state_is_fresh(home) || account_name(1, account)))
-		return rc;
-	state = xk_read(account, key);
-	if (state == XK_OK)
-		rc = 0;
-	else if (state == XK_ABSENT && state_is_fresh(home) && !xf_random(key, 32)) {
-		state = xk_add(account, key);
-		if (state == XK_OK || state == XK_DUPLICATE)
-			rc = 0; /* xp_wrap re-reads the winner of a concurrent init. */
-	}
+	if (!xp_home(home) && !raw_from_file(home, key))
+		rc = derive_wrap(key, out);
 	xf_wipe(key, sizeof(key));
 	return rc;
 }
@@ -541,7 +480,8 @@ static int secret_with_wrap(const unsigned char wrap[32], unsigned char secret[3
 		xf_wipe(secret, 32);
 	return rc;
 }
-int xp_load_secret(unsigned char secret[32])
+
+static int xp_load_secret(unsigned char secret[32])
 {
 	unsigned char wrap[32];
 	int rc = xp_wrap(wrap);
@@ -553,36 +493,60 @@ int xp_load_secret(unsigned char secret[32])
 	return rc;
 }
 
-/* XFILE_UNLOCK_FILE is accepted in Keychain mode ONLY for this command.
- * When identity/state already exists, authenticate the raw recovery key
- * against the protected identity before enrolling it with macOS. */
-int xp_keychain_import(void)
+struct xp_device_key {
+	unsigned char secret[32];
+};
+
+void xp_device_close(struct xp_device_key *key)
 {
-	unsigned char raw[32], existing[32], secret[32], wrap[32];
-	char home[XV_PATH], account[33];
-	enum xk_result state;
-	int rc = 4;
-	if (wrap_backend() != WRAP_KEYCHAIN || !getenv("XFILE_UNLOCK_FILE") ||
-	    init_home() || xp_home(home) || raw_from_file(home, raw) || derive_wrap(raw, wrap))
-		goto done;
-	if (!state_is_fresh(home) && secret_with_wrap(wrap, secret))
-		goto done;
-	if (account_name(1, account))
-		goto done;
-	state = xk_read(account, existing);
-	if (state == XK_ABSENT) {
-		state = xk_add(account, raw);
-		if (state == XK_OK || state == XK_DUPLICATE)
-			state = xk_read(account, existing);
+	if (!key)
+		return;
+	xf_wipe(key, sizeof(*key));
+	free(key);
+}
+
+int xp_device_open(struct xp_device_key **out)
+{
+	struct xp_device_key *key;
+	int rc;
+
+	*out = NULL;
+	key = malloc(sizeof(*key));
+	if (!key)
+		return 7;
+	rc = xp_load_secret(key->secret);
+	if (rc) {
+		xp_device_close(key);
+		return rc;
 	}
-	if (state == XK_OK && !memcmp(raw, existing, sizeof(raw)))
-		rc = 0;
-done:
-	xf_wipe(raw, sizeof(raw));
-	xf_wipe(existing, sizeof(existing));
-	xf_wipe(secret, sizeof(secret));
-	xf_wipe(wrap, sizeof(wrap));
-	return rc;
+	*out = key;
+	return 0;
+}
+
+void xp_device_public(unsigned char out[32], const struct xp_device_key *key)
+{
+	xf_public(out, key->secret);
+}
+
+void xp_device_lease_id(const struct xp_device_key *key, unsigned char out[32])
+{
+	/* Preserve the existing, process-local lease cache discriminator. */
+	xf_sha256(key->secret, sizeof(key->secret), out);
+}
+
+int xp_device_shared(unsigned char out[32], const struct xp_device_key *key,
+		     const unsigned char peer[32])
+{
+	return xf_x25519(out, key->secret, peer);
+}
+
+int xp_device_handshake(struct xp_session *session, int fd, int initiator,
+			const struct xp_device_key *key,
+			const unsigned char responder[32],
+			const unsigned char workspace[16], int64_t deadline_ms)
+{
+	return xp_handshake_until(session, fd, initiator, key->secret,
+				  responder, workspace, deadline_ms);
 }
 
 /* Only a fresh state may create its default key. A caller-specified key is
@@ -591,11 +555,13 @@ static int prepare_file(const char *home)
 {
 	char path[XV_PATH], *leaf;
 	unsigned char raw[32];
-	int dir, rc = 4;
-	if (xp_file_path(path) || !*path || in_tree(path, home))
+	int dir, exists, rc = 4;
+
+	if (xp_file_path(path) || in_tree(path, home))
 		return 4;
-	if (presence(path) == 1)
-		return 0; /* xp_wrap authenticates and checks permissions. */
+	exists = presence(path);
+	if (exists)
+		return exists > 0 ? 0 : 4; /* xp_wrap checks the existing file. */
 	if (getenv("XFILE_UNLOCK_FILE") || !state_is_fresh(home))
 		return 4;
 	leaf = strrchr(path, '/');
@@ -655,7 +621,6 @@ int xp_bootstrap(int allow_new)
 	char home[XV_PATH];
 	struct stat sb;
 	unsigned char secret[32];
-	enum wrap_backend backend;
 	int dir, rc = 4;
 	if (allow_new) {
 		const char *vault = getenv("XFILE_VAULT_DIR");
@@ -677,13 +642,10 @@ int xp_bootstrap(int allow_new)
 	 * It serializes competing first-use processes and is released on exit. */
 	if (lock_directory(dir))
 		goto end;
-	backend = wrap_backend();
-	if (backend == WRAP_INVALID)
-		goto end;
 	if (fstatat(dir, "identity", &sb, AT_SYMLINK_NOFOLLOW)) {
 		if (errno != ENOENT || !allow_new || !state_is_fresh(home))
 			goto end;
-		rc = backend == WRAP_FILE ? prepare_file(home) : prepare_keychain(home);
+		rc = prepare_file(home);
 		if (rc)
 			goto end;
 		rc = new_identity(dir);
@@ -691,14 +653,10 @@ int xp_bootstrap(int allow_new)
 			goto end;
 	}
 	rc = xp_load_secret(secret);
-	if (rc) {
-		if (backend == WRAP_FILE)
-			fputs("xfile: unable to open the device identity using file-based unlock. "
-			      "Check the original identity and its 32-byte unlock file (mode 0600).\n", stderr);
-		else
-			fputs("xfile: unable to open the device identity using the macOS Keychain. "
-			      "Check the original identity, keychain-id and matching Keychain item.\n", stderr);
-	} else
+	if (rc)
+		fputs("xfile: cannot unlock the device identity. Restore the original "
+		      "identity and its 32-byte unlock file (mode 0600).\n", stderr);
+	else
 		rc = check_device_id(dir, secret);
 end:
 	if (dir >= 0)
@@ -923,8 +881,8 @@ static int profile_location_ok(const char *root)
 {
 	char home[XV_PATH], key[XV_PATH], canonical[XV_PATH];
 	if (xp_home(home) || in_tree(home, root) || in_tree(root, home) ||
-	    xp_file_path(key) || (*key && (!realpath(key, canonical) ||
-					   strcmp(canonical, key) || in_tree(key, root))))
+	    xp_file_path(key) || !realpath(key, canonical) ||
+	    strcmp(canonical, key) || in_tree(key, root))
 		return 4;
 	return 0;
 }
@@ -1267,18 +1225,6 @@ int xp_pair_merge(const struct xp_profile *base, const char *alias,
 	return pair_update(base, alias, pub, endpoint, 1);
 }
 
-int xp_peer_key(const char *alias, unsigned char out[32])
-{
-	struct xp_profile p;
-	if (xp_load_profile(&p))
-		return 4;
-	for (size_t i = 0; i < p.count; i++)
-		if (!strcmp(alias, p.nodes[i].alias)) {
-			memcpy(out, p.nodes[i].pub, 32);
-			return 0;
-		}
-	return 4;
-}
 int xp_check_root(const char *root)
 {
 	struct xp_profile p;
@@ -1293,3 +1239,17 @@ int xp_workspace(const char *root, unsigned char out[16])
 	memcpy(out, p.workspace, 16);
 	return 0;
 }
+
+int xp_validate_recipient(const unsigned char key[32])
+{
+	unsigned char secret[32], self[32], shared[32];
+	int rc = xp_load_secret(secret);
+
+	if (!rc) {
+		xf_public(self, secret);
+		rc = !memcmp(self, key, sizeof(self)) || xf_x25519(shared, secret, key);
+	}
+	xf_wipe(secret, sizeof(secret));
+	xf_wipe(shared, sizeof(shared));
+	return rc;
+}
diff --git a/xfile/protect/path.c b/xfile/protect/path.c
new file mode 100644
index 0000000000000000000000000000000000000000..658af08728a0e777d89f6dc97abb5ed8d0605c83
--- /dev/null
+++ b/xfile/protect/path.c
@@ -0,0 +1,76 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+#include "git-compat-util.h"
+#include "xfile/core/item.h"
+#include "xfile/protect/validate.h"
+#include "xfile/protect/xfunicode.h"
+
+/* Authenticated old records remain listable and removable even if their names
+ * are now excluded by stronger device-name rules. New capture/application
+ * always validates the current rules. */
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
+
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
+
+int xfile_path_ok(const char *path)
+{
+	return path_ok(path, 0);
+}
+
+int xfile_stored_path_ok(const char *path)
+{
+	return path_ok(path, 1);
+}
diff --git a/xfile/protect/protect.c b/xfile/protect/protect.c
new file mode 100644
index 0000000000000000000000000000000000000000..bbaedf1a689bc81e72c543f532349e861cd21c08
--- /dev/null
+++ b/xfile/protect/protect.c
@@ -0,0 +1,106 @@
+#include "git-compat-util.h"
+#include "dir.h"
+#include "gettext.h"
+#include "path.h"
+#include "repository.h"
+#include "strbuf.h"
+#include "string-list.h"
+#include "xfile/core/item.h"
+#include "xfile/protect/validate.h"
+#include "xfile/protect/protect.h"
+#include "xfile/protect/rules-internal.h"
+#include "xfile/protect/xfunicode.h"
+
+struct xfile_rules {
+	char *gitdir;
+	struct string_list paths;
+};
+
+/* Compare whole components; an operation on a directory also touches children. */
+int xfile_paths_overlap(const char *a, const char *b)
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
+int xfile_read_rules_file(const char *file, struct strbuf *out)
+{
+	struct stat st;
+	if (lstat(file, &st) < 0)
+		return errno == ENOENT ? 0 : -1;
+	if (!S_ISREG(st.st_mode) || st.st_size > (off_t)(16 * 1024 * 1024))
+		return -1;
+	return strbuf_read_file(out, file, 0) < 0 || memchr(out->buf, 0, out->len) ? -1 : 0;
+}
+
+void xfile_clear_rules(struct repository *r)
+{
+	if (!r->xfile_rules)
+		return;
+	free(r->xfile_rules->gitdir);
+	string_list_clear(&r->xfile_rules->paths, 0);
+	FREE_AND_NULL(r->xfile_rules);
+}
+
+/* Validate the whole registry before using or editing any of it. Restore
+ * line endings so that an edit preserves the exact bytes of other rules. */
+int xfile_parse_registry(struct strbuf *data, struct string_list *paths)
+{
+	char *p, *nl;
+
+	for (p = data->buf; p < data->buf + data->len; p = nl + 1) {
+		nl = strchr(p, '\n');
+		if (!nl)
+			return -1;
+		*nl = 0;
+		if (!xfile_stored_path_ok(p)) {
+			*nl = '\n';
+			return -1;
+		}
+		if (paths)
+			string_list_append(paths, p);
+		*nl = '\n';
+	}
+	return 0;
+}
+
+static struct xfile_rules *load_rules(struct repository *r)
+{
+	struct xfile_rules *rules;
+	char *file = repo_git_path(r, "xfile-protected");
+	struct strbuf data = STRBUF_INIT;
+
+	if (xfile_read_rules_file(file, &data))
+		die(_("cannot read XFile protection records"));
+	free(file);
+	CALLOC_ARRAY(rules, 1);
+	rules->gitdir = xstrdup(repo_get_git_dir(r));
+	string_list_init_dup(&rules->paths);
+	if (xfile_parse_registry(&data, &rules->paths))
+		die(_("invalid XFile protection records"));
+	strbuf_release(&data);
+	return rules;
+}
+
+int xfile_protected(struct repository *r, const char *path)
+{
+	struct string_list_item *item;
+
+	if (!r || !r->gitdir || !path || !*path)
+		return 0;
+	if (r->xfile_rules && strcmp(r->xfile_rules->gitdir, repo_get_git_dir(r)))
+		xfile_clear_rules(r);
+	if (!r->xfile_rules)
+		r->xfile_rules = load_rules(r);
+	for_each_string_list_item(item, &r->xfile_rules->paths)
+		if (xfile_paths_overlap(path, item->string))
+			return 1;
+	return 0;
+}
diff --git a/xfile/protect/protect.h b/xfile/protect/protect.h
new file mode 100644
index 0000000000000000000000000000000000000000..d0fd243d2aaa30b12321f39b64c560cff8575d75
--- /dev/null
+++ b/xfile/protect/protect.h
@@ -0,0 +1,15 @@
+#ifndef XFILE_PROTECT_H
+#define XFILE_PROTECT_H
+
+struct repository;
+
+/*
+ * Check the path, its ancestors and descendants before a destructive
+ * operation. The local snapshot never depends on the device service.
+ * Discard the snapshot on a new index transaction, after interactive
+ * selection, on local registry edits and at repository teardown.
+ */
+void xfile_clear_rules(struct repository *r);
+int xfile_protected(struct repository *r, const char *path);
+
+#endif
diff --git a/xfile/protect.c b/xfile/protect/registry.c
similarity index 61%
rename from xfile/protect.c
rename to xfile/protect/registry.c
index cff072994983a6846fd8d5df8008aeb1a494e07c..96f9a24859995e885377940167f3e50bd0c8347a 100644
--- a/xfile/protect.c
+++ b/xfile/protect/registry.c
@@ -1,3 +1,4 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
 #include "git-compat-util.h"
 #include "abspath.h"
 #include "dir.h"
@@ -6,88 +7,22 @@
 #include "read-cache-ll.h"
 #include "repository.h"
 #include "strbuf.h"
-#include "string-list.h"
-#include "xfile/protect.h"
-#include "xfile/xfunicode.h"
-
-static char *loaded_from;
-static struct string_list retained = STRING_LIST_INIT_DUP;
-
-/* Compare whole components; an operation on a directory also touches children. */
-static int overlap(const char *a, const char *b)
-{
-	size_t x = strlen(a), y = strlen(b);
-	while (x && a[x - 1] == '/')
-		x--;
-	while (y && b[y - 1] == '/')
-		y--;
-	if (!git_fspathncmp(a, b, x < y ? x : y) &&
-	    (x == y || (x < y ? b[x] : a[y]) == '/'))
-		return 1;
-	return xfu_overlap(a, b);
-}
-
-static int read_file(const char *file, struct strbuf *out)
-{
-	struct stat st;
-	if (lstat(file, &st) < 0)
-		return errno == ENOENT ? 0 : -1;
-	if (!S_ISREG(st.st_mode) || st.st_size > (off_t)(16 * 1024 * 1024))
-		return -1;
-	return strbuf_read_file(out, file, 0) < 0 || memchr(out->buf, 0, out->len) ? -1 : 0;
-}
+#include "xfile/protect/protect.h"
+#include "xfile/protect/registry.h"
+#include "xfile/protect/rules-internal.h"
 
 static int matches(const char *buf, size_t len, const char *s)
 {
 	return strlen(s) == len && !memcmp(buf, s, len);
 }
 
-static void forget_rules(void)
-{
-	FREE_AND_NULL(loaded_from);
-	string_list_clear(&retained, 0);
-}
-
-/* A separate private file belongs to each linked worktree, even though
- * info/exclude is shared. No unlocking key is needed to prevent data loss. */
-int xfile_protected(struct repository *r, const char *path)
-{
-	struct string_list_item *item;
-	const char *dir;
-	if (!r || !r->gitdir || !path || !*path)
-		return 0;
-	dir = repo_get_git_dir(r);
-	if (!loaded_from || strcmp(loaded_from, dir)) {
-		char *file = repo_git_path(r, "xfile-protected");
-		struct strbuf data = STRBUF_INIT;
-		char *p, *nl;
-		forget_rules();
-		if (read_file(file, &data))
-			die("cannot read XFile protection records");
-		loaded_from = xstrdup(dir);
-		for (p = data.buf; p < data.buf + data.len; p = nl + 1) {
-			nl = strchr(p, '\n');
-			if (!nl || nl == p)
-				die("invalid XFile protection records");
-			*nl = 0;
-			string_list_append(&retained, p);
-		}
-		free(file);
-		strbuf_release(&data);
-	}
-	for_each_string_list_item(item, &retained)
-		if (overlap(path, item->string))
-			return 1;
-	return 0;
-}
-
 int xfile_tracked(struct repository *r, const char *path)
 {
 	unsigned int i;
 	if (repo_read_index(r) < 0)
 		return 1;
 	for (i = 0; i < r->index->cache_nr; i++)
-		if (overlap(r->index->cache[i]->name, path))
+		if (xfile_paths_overlap(r->index->cache[i]->name, path))
 			return 1;
 	return 0;
 }
@@ -101,7 +36,7 @@ static int edit(const char *file, const char *key, const char *rule, int add)
 	const char *p, *end;
 	int found = 0, rc = 7;
 	int fd = hold_lock_file_for_update_timeout(&lock, file, LOCK_NO_DEREF, 1500);
-	if (fd < 0 || read_file(file, &data))
+	if (fd < 0 || xfile_read_rules_file(file, &data) || (!rule && xfile_parse_registry(&data, NULL)))
 		goto done;
 	end = data.buf + data.len;
 	for (p = data.buf; p < end;) {
@@ -126,6 +61,8 @@ static int edit(const char *file, const char *key, const char *rule, int add)
 		if (rule)
 			strbuf_addf(&out, "%s\n", rule);
 	}
+	if (out.len > 16 * 1024 * 1024)
+		goto done;
 	if (!strbuf_cmp(&data, &out)) {
 		rc = 0;
 		goto done;
@@ -144,11 +81,11 @@ static int change_rule(struct repository *r, const char *path, char kind, int ad
 {
 	struct strbuf mark = STRBUF_INIT, pattern = STRBUF_INIT, wt = STRBUF_INIT;
 	char *registry = repo_git_path(r, "xfile-protected");
-	char *exclude = repo_git_path(r, "info/exclude");
+	char *exclude = repo_git_path(r, "xfile-exclude");
+	char *legacy = repo_git_path(r, "info/exclude");
 	const unsigned char *s;
 	int rc = 7;
-	if (safe_create_leading_directories(r, exclude) < 0 ||
-	    !strbuf_realpath(&wt, repo_get_work_tree(r), 0))
+	if (!strbuf_realpath(&wt, repo_get_work_tree(r), 0))
 		goto done;
 	strbuf_addstr(&mark, "# git-xfile-v1 ");
 	for (s = (unsigned char *)wt.buf; *s; s++)
@@ -181,11 +118,29 @@ static int change_rule(struct repository *r, const char *path, char kind, int ad
 			strbuf_addch(&pattern, '/');
 			rc = edit(exclude, mark.buf, pattern.buf, 0);
 		}
-		if (!rc)
-			rc = edit(registry, path, NULL, 0);
 	}
+	/* Retire only matching pairs from pre-split checkouts. Install the
+	 * new rule first, and keep protection until both removals succeed. */
+	if (!rc && file_exists(legacy)) {
+		struct strbuf data = STRBUF_INIT;
+
+		if (xfile_read_rules_file(legacy, &data))
+			rc = 7;
+		else if (strstr(data.buf, mark.buf)) {
+			strbuf_strip_suffix(&pattern, "/");
+			rc = edit(legacy, mark.buf, pattern.buf, 0);
+			if (!rc) {
+				strbuf_addch(&pattern, '/');
+				rc = edit(legacy, mark.buf, pattern.buf, 0);
+			}
+		}
+		strbuf_release(&data);
+	}
+	if (!rc && !add)
+		rc = edit(registry, path, NULL, 0);
 done:
-	forget_rules();
+	xfile_clear_rules(r);
+	free(legacy);
 	free(registry);
 	free(exclude);
 	strbuf_release(&mark);
diff --git a/xfile/protect.h b/xfile/protect/registry.h
similarity index 56%
rename from xfile/protect.h
rename to xfile/protect/registry.h
index 28f6d6ab7ccbf573d8fb5359c3ae8056990bc5ae..71a427ddc36f1fdb07ee87a54a3b97729383a169 100644
--- a/xfile/protect.h
+++ b/xfile/protect/registry.h
@@ -1,8 +1,10 @@
-#ifndef XFILE_PROTECT_H
-#define XFILE_PROTECT_H
+/* SPDX-License-Identifier: GPL-2.0-only */
+#ifndef XFILE_REGISTRY_H
+#define XFILE_REGISTRY_H
 
 struct repository;
-int xfile_protected(struct repository *r, const char *path);
+
+/* Engine only. The caller serializes registration with the index lock. */
 int xfile_tracked(struct repository *r, const char *path);
 int xfile_install_rule(struct repository *r, const char *path, char kind);
 int xfile_release_rule(struct repository *r, const char *path);
diff --git a/xfile/protect/rules-internal.h b/xfile/protect/rules-internal.h
new file mode 100644
index 0000000000000000000000000000000000000000..ddcecb976a28bbd5f1054ddfb1d9b2ceeadabcba
--- /dev/null
+++ b/xfile/protect/rules-internal.h
@@ -0,0 +1,13 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+#ifndef XFILE_RULES_INTERNAL_H
+#define XFILE_RULES_INTERNAL_H
+
+struct strbuf;
+struct string_list;
+
+int xfile_paths_overlap(const char *a, const char *b);
+int xfile_read_rules_file(const char *file, struct strbuf *out);
+/* NULL paths validates the input without retaining any records. */
+int xfile_parse_registry(struct strbuf *data, struct string_list *paths);
+
+#endif
diff --git a/xfile/protect/validate.h b/xfile/protect/validate.h
new file mode 100644
index 0000000000000000000000000000000000000000..d259fdebea0b1b7f1c6688343ee4c9d46144b9f3
--- /dev/null
+++ b/xfile/protect/validate.h
@@ -0,0 +1,9 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+#ifndef XFILE_PATH_H
+#define XFILE_PATH_H
+
+/* Only authenticated old records may use the legacy spelling rules. */
+int xfile_stored_path_ok(const char *path);
+int xfile_path_ok(const char *path);
+
+#endif
diff --git a/xfile/xfunicode-data.inc b/xfile/protect/xfunicode-data.inc
similarity index 100%
rename from xfile/xfunicode-data.inc
rename to xfile/protect/xfunicode-data.inc
diff --git a/xfile/xfunicode.c b/xfile/protect/xfunicode.c
similarity index 99%
rename from xfile/xfunicode.c
rename to xfile/protect/xfunicode.c
index e6fa1115ef674f04681951b7e057e1a7ea2ce589..1287e787a3b85031f4795b0597e1aa8b3c25c1d7 100644
--- a/xfile/xfunicode.c
+++ b/xfile/protect/xfunicode.c
@@ -1,6 +1,6 @@
 /* SPDX-License-Identifier: GPL-2.0-only */
 /* Preserve original UTF-8 spellings; compare independent portable keys. */
-#include "xfunicode.h"
+#include "xfile/protect/xfunicode.h"
 #include <stdint.h>
 #include <string.h>
 
@@ -13,7 +13,7 @@ struct property {
 	uint32_t first, last;
 	uint8_t value;
 };
-#include "xfunicode-data.inc"
+#include "xfile/protect/xfunicode-data.inc"
 
 #define COUNT(a) (sizeof(a) / sizeof((a)[0]))
 /* A filesystem component is at most 255 original UTF-8 bytes. Unicode 15.1
diff --git a/xfile/xfunicode.h b/xfile/protect/xfunicode.h
similarity index 100%
rename from xfile/xfunicode.h
rename to xfile/protect/xfunicode.h
diff --git a/xfile/tests/cancel.py b/xfile/tests/cancel.py
new file mode 100644
index 0000000000000000000000000000000000000000..dda7a76a9d33b808935b4379944ded986a2687a5
--- /dev/null
+++ b/xfile/tests/cancel.py
@@ -0,0 +1,64 @@
+# SPDX-License-Identifier: GPL-2.0-only
+"""Send signals only after the isolated transport helper has started."""
+
+import os
+from pathlib import Path
+import signal
+import subprocess
+import time
+
+root = Path.cwd()
+marker = root / "helper.pid"
+env = dict(os.environ, HOME=str(root / "cancel-home"), TEST_PID=str(marker),
+           GIT_SSH=str(root / "mock-ssh"), GIT_SSH_VARIANT="ssh")
+env.pop("GIT_SSH_COMMAND", None)
+Path(env["HOME"]).mkdir(mode=0o700)
+
+
+def check(sig, ignored, blocked=()):
+    args = ["git", "-C", "cancel", "-c", "xfile.linkBackend=git",
+            "xfile", "clone", "--all", "--timeout=3"]
+    old = signal.signal(signal.SIGINT, signal.SIG_IGN if ignored else signal.SIG_DFL)
+    if blocked:
+        mask = signal.pthread_sigmask(signal.SIG_BLOCK, blocked)
+    try:
+        proc = subprocess.Popen(args, stderr=subprocess.PIPE, env=env)
+    finally:
+        if blocked:
+            signal.pthread_sigmask(signal.SIG_SETMASK, mask)
+        signal.signal(signal.SIGINT, old)
+    try:
+        until = time.monotonic() + 8
+        while not marker.exists() or not marker.read_text().strip():
+            assert proc.poll() is None and time.monotonic() < until
+            time.sleep(0.01)
+        helper = int(marker.read_text())
+        if sig:
+            proc.send_signal(sig)
+        err = proc.communicate(timeout=8)[1]
+        assert proc.returncode == -(sig or signal.SIGTERM), (sig, err)
+        if not sig:
+            assert b"timed out" in err
+        assert not (root / "cancel/.git/index.lock").exists()
+        for _ in range(100):
+            try:
+                os.kill(helper, 0)
+            except ProcessLookupError:
+                break
+            time.sleep(0.02)
+        else:
+            raise AssertionError("transport helper survived cancellation")
+        marker.unlink()
+    finally:
+        if proc.poll() is None:
+            proc.kill()
+        proc.wait()
+
+
+check(signal.SIGINT, False)
+check(signal.SIGINT, True)
+check(signal.SIGTERM, False)
+check(None, False)
+if hasattr(signal, "pthread_sigmask"):
+    check(signal.SIGINT, False, [signal.SIGINT])
+    check(None, False, [signal.SIGALRM, signal.SIGTERM])
diff --git a/xfile/tests/check-modules.perl b/xfile/tests/check-modules.perl
new file mode 100644
index 0000000000000000000000000000000000000000..71ffe198f86dfaf7b3d92fe95805b8ebdb6d9c48
--- /dev/null
+++ b/xfile/tests/check-modules.perl
@@ -0,0 +1,56 @@
+#!/usr/bin/perl
+# SPDX-License-Identifier: GPL-2.0-only
+# Run from the source root. Check source paths, not generated object files.
+use strict;
+use warnings;
+
+sub contents {
+	my ($file) = @_;
+	open my $fh, '<', $file or die "$file: $!";
+	local $/;
+	return scalar <$fh>;
+}
+
+my $make = contents('Makefile');
+my $meson = contents('meson.build');
+my @modules = qw(cli core crypto identity protect tests transport vault);
+for my $module (@modules) {
+	my @sources = glob "xfile/$module/*.c";
+	die "no sources for $module\n" unless @sources;
+	for my $file (@sources) {
+		(my $obj = $file) =~ s/\.c$/.o/;
+		die "$file missing from Makefile\n" unless $make =~ /\Q$obj\E$/m;
+		die "$file missing from meson.build\n" unless $meson =~ /'\Q$file\E'/;
+	}
+	for my $file (@sources, glob "xfile/$module/*.h") {
+		my $text = contents($file);
+		while ($text =~ /^#\s*include\s+"(xfile\/([^\/]+)\/([^"]+))"/mg) {
+			my ($target, $owner, $name) = ($1, $2, $3);
+			die "$file: missing $target\n" unless -f $target;
+			next if $owner eq $module;
+			die "$file includes private $target\n"
+				if $name =~ /(?:-internal|_int)\.h$/;
+			die "$file should not depend on $target\n"
+				if $owner eq 'cli' || $module eq 'crypto' ||
+				   ($module eq 'identity' && $owner eq 'transport') ||
+				   ($module eq 'transport' && $owner eq 'vault' && $name ne 'stream.h') ||
+				   ($module eq 'cli' && $owner eq 'vault');
+		}
+		die "$file bypasses Core pairing or grant validation\n"
+			if $module eq 'cli' && $text =~ /\b(?:xp_pair_(?:check|merge)|xp_load_profile|xfile_resolve_grants|xv_pair_grant|xfile_link_binding|xfile_local_record|xg_list|xl_project)\b/;
+		die "$file bypasses the device key handle\n"
+			if $module ne 'identity' && $text =~ /\bxp_load_secret\b/;
+		die "$file passes a raw device key\n"
+			if $module eq 'transport' && $file =~ /\.h$/ &&
+			   $text =~ /unsigned char (?:secret|sk|server_secret)\[32\]/;
+		die "$file leaks the vault context\n"
+			if $module eq 'transport' && $text =~ /\bstruct xv_(?:store|ctx)\b/;
+	}
+}
+
+for my $file (qw(builtin/checkout.c builtin/clean.c builtin/update-index.c
+		 entry.c read-cache.c repository.c unpack-trees.c)) {
+	my $text = contents($file);
+	die "$file bypasses the protection interface\n"
+		if $text =~ /^#\s*include\s+"xfile\/(?!protect\/protect\.h")/m;
+}
diff --git a/xfile/tests/clean-prompt.perl b/xfile/tests/clean-prompt.perl
new file mode 100644
index 0000000000000000000000000000000000000000..e0cf31abc54a9661cfc7fbc73a210a11821391b3
--- /dev/null
+++ b/xfile/tests/clean-prompt.perl
@@ -0,0 +1,19 @@
+# SPDX-License-Identifier: GPL-2.0-only
+# Wait for the real prompt before publishing a worktree protection rule.
+use strict;
+use warnings;
+use IPC::Open2;
+my $pid = open2(my $from, my $to, "git", "-C", "sub", "clean", "-ix", "--", "aaa", "z");
+alarm 30;
+local $/ = "> ";
+my $prompt = <$from>;
+die "no prompt" unless defined $prompt && $prompt =~ /> $/;
+open my $file, ">", ".git/xfile-protected.lock" or die $!;
+print $file "sub/z\n" or die $!;
+close $file or die $!;
+rename ".git/xfile-protected.lock", ".git/xfile-protected" or die $!;
+print $to "1\n" or die $!;
+close $to or die $!;
+while (<$from>) { print; }
+waitpid($pid, 0) == $pid or die $!;
+exit($? >> 8);
diff --git a/xfile/tests/core.c b/xfile/tests/core.c
new file mode 100644
index 0000000000000000000000000000000000000000..7d35ea9330e2e4bbf39e0f21e7715517bb8db5b1
--- /dev/null
+++ b/xfile/tests/core.c
@@ -0,0 +1,77 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+#define USE_THE_REPOSITORY_VARIABLE
+#include "git-compat-util.h"
+#include "dir.h"
+#include "repository.h"
+#include "setup.h"
+#include "strbuf.h"
+#include "xfile/core/core.h"
+
+#define check_core(expr) do { \
+	if (!(expr)) \
+		die("core check failed: %s", #expr); \
+} while (0)
+
+static int unexpected_event(const struct xv_event *event UNUSED, void *data UNUSED)
+{
+	die("unexpected audit event before registration");
+}
+
+static int count_item(const struct xv_item *item, void *data)
+{
+	unsigned *count = data;
+
+	check_core(!strcmp(item->path, "model.step"));
+	check_core(!strcmp(xfile_item_state(item, 0), "published"));
+	check_core(item->epoch == 2 && item->expires == 1);
+	check_core(!strcmp(xfile_item_state(item, 1), "expired"));
+	(*count)++;
+	return 0;
+}
+
+/* No listener or terminal. The driver supplies an isolated account. */
+int cmd_main(int argc UNUSED, const char **argv UNUSED)
+{
+	struct xfile_ctx *ctx;
+	struct strbuf err = STRBUF_INIT;
+	struct xfile_add_options opts = { .local_only = 1, .path = "model.step" };
+	struct xv_summary summary = { 0 };
+	struct xv_item item = { .expires = 123, .received = 1 };
+	uint64_t expiry;
+	unsigned count = 0;
+
+	for (int i = XFILE_OK; i <= XFILE_AMBIGUOUS; i++)
+		check_core(strcmp(xfile_status_message(i), xfile_status_message(-1)));
+	check_core(!xfile_parse_expiry("1h", 10, &expiry) && expiry == 3610);
+	check_core(!xfile_parse_expiry("2d", 10, &expiry) && expiry == 172810);
+	check_core(xfile_parse_expiry("1h", INT64_MAX, &expiry) == XFILE_INVALID);
+	check_core(xfile_parse_expiry("0h", 10, &expiry) == XFILE_INVALID);
+	check_core(xfile_parse_expiry("12h!", 10, &expiry) == XFILE_INVALID);
+	check_core(!strcmp(xfile_item_state(&item, 122), "sealed"));
+	item.materialized = 1;
+	check_core(!strcmp(xfile_item_state(&item, 122), "ready"));
+	check_core(!strcmp(xfile_item_state(&item, 123), "expired"));
+
+	setup_git_directory(the_repository);
+	check_core(!xfile_ctx_open(the_repository, 1, 1, &ctx, &err));
+	check_core(!xfile_audit(ctx, unexpected_event, NULL));
+	check_core(!file_exists(".git/xfile-instance"));
+	check_core(!xfile_add(ctx, &opts, NULL));
+	check_core(file_exists(".git/xfile-instance"));
+	check_core(!xfile_ctx_prepare(ctx));
+	opts.set_expiry = 1;
+	opts.expires = 1;
+	check_core(!xfile_add(ctx, &opts, NULL));
+	check_core(!xfile_list(ctx, count_item, &count) && count == 1);
+	check_core(xfile_release(ctx, opts.path) == XFILE_CONFLICT);
+	check_core(!xfile_withdraw(ctx, opts.path, &summary));
+	check_core(summary.publications == 1);
+	check_core(!xfile_list(ctx, count_item, &count) && count == 1);
+	check_core(!xfile_release(ctx, opts.path));
+	check_core(!xfile_release(ctx, opts.path));
+	check_core(!err.len);
+	xfile_ctx_free(ctx);
+	xfile_ctx_free(NULL);
+	strbuf_release(&err);
+	return 0;
+}
diff --git a/xfile/tests/lib-peer.sh b/xfile/tests/lib-peer.sh
new file mode 100644
index 0000000000000000000000000000000000000000..62958c409a36929171fd9bb58bec063104ee4d7c
--- /dev/null
+++ b/xfile/tests/lib-peer.sh
@@ -0,0 +1,67 @@
+# Shared helpers for isolated, loopback-only XFile peers.
+
+device () {
+	name=$1 &&
+	shift &&
+	HOME="$TRASH_DIRECTORY/$name" git -C "$name/project" "$@"
+}
+
+inventory () {
+	for peer in alpha beta third
+	do
+		device "$peer" for-each-ref &&
+		device "$peer" ls-files --stage &&
+		device "$peer" cat-file --batch-all-objects --batch-check ||
+		return 1
+	done &&
+	git -C origin for-each-ref &&
+	git -C origin cat-file --batch-all-objects --batch-check
+}
+
+profile () {
+	local who="$1" port="$2" peer endpoint &&
+	shift 2 &&
+	(
+		umask 077 &&
+		echo "workspace 00112233445566778899aabbccddeeff" &&
+		echo "name $who" &&
+		echo "root $(cd "$who/project" && pwd -P)" &&
+		echo "listen tcp:127.0.0.1:$port" &&
+		for peer
+		do
+			case "$peer" in
+			alpha) endpoint=$XFILE_TEST_PORT ;;
+			beta) endpoint=$XFILE_DEPUTY_PORT ;;
+			third) endpoint=29822 ;;
+			esac &&
+			echo "peer $peer $(cat "$peer/id") tcp:127.0.0.1:$endpoint" ||
+			exit 1
+		done
+	) >"$who/profile.tmp" &&
+	chmod 600 "$who/profile.tmp" &&
+	device "$who" xfile--service config import --file "$TRASH_DIRECTORY/$who/profile.tmp"
+}
+
+start_server () {
+	local server="$1" client="$2" match="$3" pid attempt &&
+	shift 3 || return 1
+	HOME="$TRASH_DIRECTORY/$server" "$GIT_EXEC_PATH/git" -C "$server/project" \
+		"$@" >"$server.out" 2>"$server.err" &
+	pid=$! &&
+	test_when_finished "kill $pid && { wait $pid || :; }" &&
+	for attempt in 1 2 3 4 5
+	do
+		kill -0 "$pid" || return 1
+		if device "$client" xfile list --available --json >offered &&
+		   grep "$match" offered
+		then
+			return 0
+		fi
+		sleep 1
+	done &&
+	return 1
+}
+
+start_link () {
+	start_server alpha beta "$expected" xfile link "$@" --to=beta
+}
diff --git a/xfile/tests/pair.py b/xfile/tests/pair.py
new file mode 100644
index 0000000000000000000000000000000000000000..6e690b64c9378c4565365c6775d98049f65097fb
--- /dev/null
+++ b/xfile/tests/pair.py
@@ -0,0 +1,111 @@
+# SPDX-License-Identifier: GPL-2.0-only
+"""Exercise first use in two controlling terminals with no imported profile."""
+
+import contextlib
+import os
+import pty
+import re
+import select
+import signal
+import sys
+import time
+
+
+@contextlib.contextmanager
+def terminal(home, *args):
+    pid, fd = pty.fork()
+    if not pid:
+        os.environ["HOME"] = os.path.abspath(home)
+        os.environ["GIT_TERMINAL_PROMPT"] = "1"
+        os.chdir(os.path.join(home, "project"))
+        os.execvp("git", ["git", "xfile", *args])
+    try:
+        yield fd
+        if home == "receiver":
+            deadline = time.monotonic() + 30
+            while time.monotonic() < deadline:
+                child, status = os.waitpid(pid, os.WNOHANG)
+                if child:
+                    pid = None
+                    if status:
+                        raise RuntimeError("receiver failed: %d" % status)
+                    break
+                time.sleep(0.05)
+            else:
+                raise RuntimeError("receiver did not finish")
+    finally:
+        os.close(fd)
+        if pid is not None:
+            try:
+                os.kill(pid, signal.SIGKILL)
+            except ProcessLookupError:
+                pass
+            os.waitpid(pid, 0)
+
+
+def expect(fd, prompt):
+    deadline = time.monotonic() + 30
+    data = b""
+    while prompt not in data:
+        remaining = deadline - time.monotonic()
+        if remaining <= 0 or not select.select([fd], [], [], remaining)[0]:
+            raise RuntimeError("timed out waiting for %r" % prompt)
+        chunk = os.read(fd, 4096)
+        if not chunk:
+            raise RuntimeError("EOF waiting for %r" % prompt)
+        data += chunk
+    return data
+
+
+def fingerprint(fd):
+    message = expect(fd, b"Type yes to pair")
+    return re.search(rb"Verification fingerprint: ([^\r\n]+)", message)[1]
+
+
+# Keep discovery local. Only run when the caller permits the default
+# invitation and data listeners on this host.
+os.environ["XFILE_INVITE_INTERFACE"] = "none"
+os.environ.pop("XFILE_INVITE_LOCAL_PORT", None)
+mode = sys.argv[1]
+if mode == "code":
+    args = ["invite", "--dir=docs", "--code"]
+else:
+    args = ["link"]
+    if mode == "file":
+        args.append("--file=model.step")
+
+with terminal("publisher", *args) as source:
+    if mode == "code":
+        preview = expect(source, b"Valid for five minutes")
+        code = re.search(rb"Invitation code: ([0-9a-f]{32})", preview)[1]
+        port = re.search(rb"Invitation TCP port (\d+)", preview)[1].decode()
+        clone = ["clone", "--code", "--connect=tcp:127.0.0.1:" + port]
+    else:
+        preview = expect(source, b"open for comparison.")
+        clone = ["clone"]
+    if b"private" in preview or (b"model.step" in preview) != (mode == "file"):
+        raise RuntimeError("incorrect publication scope")
+    with terminal("receiver", *clone) as target:
+        if mode == "code":
+            expect(target, b"Enter to cancel")
+            os.write(target, code + b"\n")
+        else:
+            expect(target, b"Select invitation number")
+            os.write(target, b"1\n")
+            if fingerprint(target) != fingerprint(source):
+                raise RuntimeError("different fingerprints")
+            for fd in (source, target):
+                os.write(fd, b"yes\n")
+        selection = expect(target, b"Select item number")
+        if mode == "code" and code in selection:
+            raise RuntimeError("invitation code echoed by the terminal")
+        os.write(target, b"all\n" if mode == "all" else b"1\n")
+        expect(target, b"[y/N]")
+        os.write(target, b"y\n")
+    if mode == "all":
+        reports = expect(source, b"extra  100%  Confirmed: ready in worktree")
+        peer = re.search(rb"Paired with (\S+)\. Sharing", reports)[1]
+        for path in (b"docs", b"extra"):
+            label = b"[" + peer + b"] " + path
+            if reports.count(label + b"  100%  Confirmed: ready in worktree") != 1:
+                raise RuntimeError("missing or duplicate receipt for %r" % label)
diff --git a/xfile/tests/stream.c b/xfile/tests/stream.c
new file mode 100644
index 0000000000000000000000000000000000000000..d52677b03bfd46014dbafb765815c4df0eb609d9
--- /dev/null
+++ b/xfile/tests/stream.c
@@ -0,0 +1,149 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+#include "git-compat-util.h"
+#include "xfile/crypto/xfcrypto.h"
+#include "xfile/vault/xfvault.h"
+#include "xfile/vault/stream.h"
+
+/* Keep the checks active in builds with assertions disabled. */
+#define check_stream(expr) do { \
+	if (!(expr)) \
+		die("stream check failed: %s", #expr); \
+} while (0)
+
+static int unlock(unsigned char key[32])
+{
+	return xf_random(key, 32);
+}
+
+static int select_item(const struct xv_item *item, void *out)
+{
+	*(struct xv_item *)out = *item;
+	return 0;
+}
+
+/* Run with two private stores, no daemon, clock manipulation or network. */
+static void check_grants(void)
+{
+	const unsigned char peers[][32] = { { 1 }, { 2 }, { 3 } };
+	struct xv_store *src, *dst;
+	struct xv_ctx owner = { 0 }, receiver = { 0 };
+	struct xv_transfer transfer = { 0 };
+	struct xv_item item = { 0 }, next = { 0 };
+	struct xv_stream listener = {
+		.mode = XV_SERVE,
+		.scope = { .offers = &item, .count = 1, .peer = peers[0],
+			   .file_recipient = peers[0] }
+	};
+	struct xv_stream *bound;
+	struct xv_summary summary = { 0 };
+	unsigned char key[32];
+	uint64_t expires;
+	int fd;
+
+	check_stream(!xv_store_open(&src, "source", "work", unlock));
+	check_stream(!xv_store_open(&dst, "destination", "target", unlock));
+	owner.storage = src;
+	receiver.storage = dst;
+	check_stream(!xv_add_via(&owner, "sample", peers, 2, 1, 0, 0, 0,
+				 peers, 1, 1));
+	check_stream(!xv_list(&owner, peers[0], select_item, &item));
+	check_stream(item.epoch && !strcmp(item.path, "sample"));
+	listener.view = owner;
+	bound = xvs_bind(&listener, peers[0]);
+	check_stream(bound && !xvs_report_item(&listener, item.share, item.version, item.epoch));
+	check_stream(xvs_report_item(bound, item.share, item.version, item.epoch) == &item);
+	check_stream(!xvs_report_item(bound, item.share, item.version, item.epoch + 1));
+	check_stream(!xv_permit(&owner, peers[0], peers[1], item.share,
+				item.version, item.epoch, &expires));
+	check_stream(xv_permit(&owner, peers[1], peers[0], item.share,
+			       item.version, item.epoch, &expires) == 5);
+	check_stream(xv_permit(&owner, peers[0], peers[2], item.share,
+			       item.version, item.epoch, &expires) == 5);
+	check_stream(xv_export(&owner, peers[2], item.share, item.version,
+			       item.epoch, &fd, key) == 5 && fd == -1);
+	check_stream(!xv_export(&owner, peers[0], item.share, item.version,
+				item.epoch, &fd, key));
+
+	/* Withdrawal invalidates an already authenticated transfer. */
+	check_stream(!xv_begin_transfer(&receiver, &transfer));
+	check_stream(!xv_clean_report(&receiver, &summary));
+	check_stream(xv_receive(&receiver, peers[2], &item, key, fd,
+				1, NULL, NULL) == 5);
+	check_stream(!xv_begin_transfer(&receiver, &transfer));
+	check_stream(!xv_receive(&receiver, peers[2], &item, key, fd,
+				 1, NULL, NULL));
+	close(fd);
+	xf_wipe(key, sizeof(key));
+
+	/* Content is unchanged, but a reduced ACL must revoke old grants. */
+	check_stream(!xv_add_via(&owner, "sample", peers + 1, 1, 1, 0, 0, 0,
+				 NULL, 0, 0));
+	check_stream(!xv_list(&owner, peers[1], select_item, &next));
+	check_stream(next.epoch > item.epoch &&
+		     !memcmp(next.version, item.version, sizeof(item.version)));
+	check_stream(!xvs_report_item(bound, item.share, item.version, item.epoch));
+	xvs_unbind(bound);
+	check_stream(xv_allowed(&owner, peers[1], next.share, next.version,
+				item.epoch) == 5);
+	check_stream(xv_allowed(&owner, peers[0], next.share, next.version,
+				next.epoch) == 5);
+	check_stream(!xv_allowed(&owner, peers[1], next.share, next.version,
+				 next.epoch));
+	check_stream(!xv_add_via(&owner, "sample", peers, 2, 1, 1, 1, 0,
+				 NULL, 0, 0));
+	check_stream(!xv_list(&owner, NULL, select_item, &next));
+	check_stream(next.expires == 1);
+	check_stream(xv_allowed(&owner, peers[1], next.share, next.version,
+				next.epoch) == 5);
+	check_stream(!xv_gc(&owner) && !xv_gc(&owner));
+	xv_store_close(dst);
+	xv_store_close(src);
+}
+
+int cmd_main(int argc, const char **argv)
+{
+	unsigned char a[32] = { 1 }, b[32] = { 2 }, key[32] = { 0 };
+	struct xv_item item = { .kind = 'f' };
+	struct xv_stream listener = {
+		.mode = XV_SERVE,
+		.scope = { .offers = &item, .count = 1, .peer = a, .file_recipient = a }
+	};
+	struct xv_stream inventory = { .mode = XV_INVENTORY };
+	struct xv_stream fetch = { .mode = XV_FETCH };
+	struct xv_stream *s;
+	int fd;
+
+	if (argc == 2 && !strcmp(argv[1], "grants")) {
+		check_grants();
+		return 0;
+	}
+	check_stream(argc == 1);
+
+	/* These checks must reject the operation before touching any store. */
+	check_stream(!xvs_bind(&inventory, a));
+	check_stream(!xvs_bind(&fetch, a));
+	check_stream(!xvs_bind(&listener, b));
+	s = xvs_bind(&listener, a);
+	check_stream(s && xvs_scoped(s));
+	check_stream(!xvs_bind(s, a));
+	check_stream(xvs_export(s, b, a, a, 1, &fd, key) == 5);
+	check_stream(xvs_allowed(s, b, a, a, 1) == 5);
+	check_stream(xvs_permit(s, a, b, a, a, 1, NULL) == 5);
+	check_stream(xvs_list(s, NULL, NULL, NULL) == 5);
+	check_stream(xvs_cached(s, a, a, a, 1, &fd, key) == 5);
+	check_stream(xvs_forget(s, a, a, a, 1) == 5);
+	check_stream(xvs_receive(s, a, &item, key, -1) == 5);
+	check_stream(xvs_receive(&inventory, a, &item, key, -1) == 5);
+	check_stream(xvs_receive(&fetch, a, &item, key, -1) == 5);
+	check_stream(xvs_apply_cached(&inventory, &item) == 5);
+	check_stream(xvs_restore_mode(&inventory, &item) == 5);
+	check_stream(xvs_can_apply(s, "file") == 5);
+	check_stream(xvs_check_publication(&listener, NULL, 0) == 5);
+	xvs_unbind(s);
+	listener.scope.count = 0;
+	check_stream(!xvs_bind(&listener, a));
+	listener.scope.count = 1;
+	listener.scope.offers = NULL;
+	check_stream(!xvs_bind(&listener, a));
+	return 0;
+}
diff --git a/xfile/tests/turn.py b/xfile/tests/turn.py
new file mode 100644
index 0000000000000000000000000000000000000000..0cb0d8fe4dee42f153df00ff8f76c393a70a78c3
--- /dev/null
+++ b/xfile/tests/turn.py
@@ -0,0 +1,216 @@
+# SPDX-License-Identifier: GPL-2.0-only
+"""A local RFC 6062 active-connection fixture. Only dial the test publisher."""
+
+import hashlib
+import hmac
+import os
+from pathlib import Path
+import select
+import signal
+import socket
+import struct
+import subprocess
+import sys
+import time
+
+home = Path("beta").resolve()
+env = dict(os.environ, HOME=str(home), GIT_CONFIG_GLOBAL=str(home / ".gitconfig"))
+git = ["git", "-C", "beta/project", "xfile"]
+key = hashlib.sha256(b"user:example:fixture").digest()
+cookie = bytes.fromhex("2112a442")
+port = int(sys.argv[1])
+slow = "--slow" in sys.argv
+refreshes = []
+
+
+def attribute(kind, value):
+    return struct.pack("!HH", kind, len(value)) + value + bytes(-len(value) % 4)
+
+
+nonce = b"obMatJos2wAAAfixture"
+fresh = b"obMatJos2wAAArenewed"
+
+
+def authentication(token):
+    return (attribute(30, hashlib.sha256(b"user:example").digest()) +
+            attribute(20, b"example") + attribute(21, token) +
+            attribute(0x8002, bytes.fromhex("00020000")) +
+            attribute(29, bytes.fromhex("00020000")))
+
+
+def mac(data):
+    return attribute(28, hmac.new(key, data, "sha256").digest())
+
+
+def read(sock, size):
+    data = b""
+    while len(data) < size:
+        part = sock.recv(size - len(data))
+        assert part
+        data += part
+    return data
+
+
+def exchange(sock, method, attrs, reply, mode="ok", token=nonce):
+    kind, length, tx = struct.unpack("!HH16s", read(sock, 20))
+    assert kind == method and tx[:4] == cookie
+    msg = read(sock, length)
+    if mode == "challenge":
+        assert msg == attrs
+        sock.sendall(struct.pack("!HH16s", 0x110 | method, len(reply), tx) + reply)
+        return
+    auth = authentication(token)
+    prefix = struct.pack("!HH16s", method, length, tx) + attrs + auth
+    assert msg == attrs + auth + mac(prefix)
+    if mode.startswith("stale"):
+        replacement = {"stale-repeat": token, "stale-privacy": b"obMatJos2gAAAfresh"}
+        reply = (attribute(9, bytes([0, 0, 4, 38])) +
+                 attribute(20, b"wrong" if mode == "stale-realm" else b"example") +
+                 attribute(21, replacement.get(mode, fresh)) +
+                 attribute(0x8002, bytes.fromhex("00020000")))
+        signed = mode == "stale-bad-tag"
+        data = struct.pack("!HH16s", 0x110 | method, len(reply) + 36 * signed, tx) + reply
+        if signed:
+            data += bytes.fromhex("001c0020") + bytes(32)
+        sock.sendall(data)
+        return tx
+    if mode == "wrong-id":
+        tx = bytes(16)
+    data = struct.pack("!HH16s", 0x100 | method, len(reply) + 36, tx) + reply
+    tag = mac(data)
+    if mode == "bad-tag":
+        tag = tag[:-1] + bytes([tag[-1] ^ 1])
+    sock.sendall(data + tag)
+    return tx
+
+
+def serve(control, mode, count):
+    control.settimeout(6)
+    alloc = attribute(25, bytes([6, 0, 0, 0]))
+    challenge = (attribute(9, bytes([0, 0, 4, 1])) + attribute(20, b"example") +
+                 attribute(21, nonce) + attribute(0x8002, bytes.fromhex("00020000")))
+    exchange(control, 3, alloc, challenge, "challenge")
+    addr = struct.pack("!HHI", 1, port ^ 0x2112, 0x7f000001 ^ 0x2112a442)
+    token = nonce
+    if mode == "recover" and count == 1:
+        old = exchange(control, 3, alloc, b"", "stale")
+        token = fresh
+    reply = attribute(22, addr) + attribute(13, struct.pack("!I", 60))
+    tx = exchange(control, 3, alloc, reply, mode, token)
+    if token == fresh:
+        assert tx != old
+    if mode in ("wrong-id", "bad-tag") or mode.startswith("stale"):
+        # Early header rejection may reset a stream with unread bytes.
+        try:
+            assert control.recv(1) == b""
+        except ConnectionResetError:
+            pass
+        return
+    connection = attribute(42, b"test")
+    exchange(control, 10, attribute(18, addr), connection, token=token)
+    with listener.accept()[0] as data, socket.create_connection(("127.0.0.1", port), 6) as peer:
+        data.settimeout(6)
+        exchange(data, 11, connection, b"", token=token)
+        forwarded = 0
+        while True:
+            ready = select.select([data, peer, control], [], [], 8)[0]
+            assert ready
+            for src in ready:
+                if src == control:
+                    if not control.recv(1, socket.MSG_PEEK):
+                        return
+                    if token == nonce:
+                        exchange(control, 4, b"", b"", "stale")
+                        token = fresh
+                    exchange(control, 4, b"", attribute(13, struct.pack("!I", 60)), token=token)
+                    refreshes.append(time.monotonic())
+                    continue
+                buf = src.recv(4096)
+                if not buf:
+                    return
+                if src == peer:
+                    forwarded += len(buf)
+                    if count >= 2 and forwarded > 256:
+                        if mode == "drop" or (mode == "recover" and count == 2):
+                            return
+                        if mode == "corrupt":
+                            buf = buf[:-1] + bytes([buf[-1] ^ 1])
+                            mode = "tampered"
+                if slow and mode == "recover" and src == peer:
+                    # Drain 1 MiB in 36s, crossing the 30s refresh point
+                    # without stalling an individual data frame.
+                    time.sleep(36 * len(buf) / 1048576)
+                (peer if src == data else data).sendall(buf)
+
+
+def run(mode):
+    args = ["clone", "--host=alpha", "--file=turn.step"]
+    if mode == "timeout":
+        args.append("--timeout=2")
+    proc = subprocess.Popen(git + args, env=env, stderr=subprocess.PIPE)
+    try:
+        count = 0
+        deadline = time.monotonic() + (90 if slow else 30)
+        while proc.poll() is None:
+            assert time.monotonic() < deadline
+            if not select.select([listener], [], [], 0.1)[0]:
+                assert count or proc.poll() is None, "client exited before connecting"
+                continue
+            with listener.accept()[0] as control:
+                count += 1
+                if mode in ("timeout", "cancel"):
+                    control.settimeout(6)
+                    read(control, 28)
+                    if mode == "cancel":
+                        proc.send_signal(signal.SIGINT)
+                    assert control.recv(1) == b""
+                else:
+                    try:
+                        serve(control, mode, count)
+                    except (ConnectionResetError, BrokenPipeError):
+                        if mode != "corrupt":
+                            raise
+            if mode not in ("recover", "drop", "corrupt"):
+                break
+        err = proc.communicate(timeout=8)[1]
+        success = mode == "recover"
+        expected = {"recover": 3, "drop": 3, "corrupt": 2}
+        assert count == expected.get(mode, 1), (mode, count, err)
+        assert (proc.returncode == 0) == success, (mode, err)
+        assert b"fixture" not in err
+        if mode == "corrupt":
+            assert proc.returncode == 6
+        if mode == "timeout":
+            assert b"timed out" in err
+        if mode == "cancel":
+            assert proc.returncode == -signal.SIGINT
+        assert (home / "project/turn.step").exists() == success
+        assert not (home / "project/.git/index.lock").exists()
+    finally:
+        if proc.poll() is None:
+            proc.kill()
+        proc.wait()
+
+
+with socket.socket() as listener:
+    listener.settimeout(6)
+    listener.bind(("127.0.0.1", 0))
+    listener.listen(4)
+    endpoint = "127.0.0.1:%d" % listener.getsockname()[1]
+    subprocess.check_call(git + ["config", "turn", endpoint], env=env)
+    credentials = home / ".local/state/git-xfile/turn"
+    try:
+        credentials.write_text(endpoint + "\nexample\nuser\nfixture\n")
+        credentials.chmod(0o644)
+        result = subprocess.run(git + ["list", "--available"], env=env, timeout=6)
+        assert result.returncode and not select.select([listener], [], [], 0)[0]
+        credentials.chmod(0o600)
+        for case in ("wrong-id", "bad-tag", "stale-realm", "stale-repeat",
+                     "stale-privacy", "stale-bad-tag", "timeout", "cancel",
+                     "corrupt", "drop", "recover"):
+            run(case)
+        if slow:
+            assert refreshes
+    finally:
+        credentials.unlink()
+        subprocess.check_call(git + ["config", "turn", "off"], env=env)
diff --git a/xfile/xfbulletin.c b/xfile/transport/xfbulletin.c
similarity index 96%
rename from xfile/xfbulletin.c
rename to xfile/transport/xfbulletin.c
index 23da3e0c59ed5eead09d2c3d15f98fcd340d7eef..98983ff5b3a6fcbd84f0c2c6624ac151ec27c9e3 100644
--- a/xfile/xfbulletin.c
+++ b/xfile/transport/xfbulletin.c
@@ -1,8 +1,11 @@
 /* SPDX-License-Identifier: GPL-2.0-only */
 #include "git-compat-util.h"
+#include "xfile/core/item.h"
+#include "xfile/identity/device-key.h"
+#include "xfile/protect/validate.h"
 #include "strbuf.h"
-#include "xflan.h"
-#include "xfbulletin.h"
+#include "xfile/transport/xflan.h"
+#include "xfile/transport/xfbulletin.h"
 
 #define XB_ROOT "refs/xfile/v6/"
 #define XB_MAX (16 * 1024)
@@ -28,7 +31,8 @@ struct grant_state {
 };
 struct xb_owner {
 	struct xg_remote remote;
-	unsigned char secret[32], pub[32], token[32], project[16], gen[16];
+	struct xp_device_key *secret;
+	unsigned char pub[32], token[32], project[16], gen[16];
 	unsigned char pins[XP_MAX_PEERS][32];
 	size_t npins, ngrants;
 	struct grant_state grants[XP_MAX_PEERS];
@@ -238,7 +242,7 @@ static int make_catalog(struct strbuf *s, const char *name, const struct xg_rout
 		return 2;
 	append_u16(s, single_file ? UINT16_MAX : count);
 	for (i = 0; i < count; i++)
-		if ((!single_file && items[i].kind != 'd') || !xv_stored_path_ok(items[i].path) ||
+		if ((!single_file && items[i].kind != 'd') || !xfile_stored_path_ok(items[i].path) ||
 		    append_string(s, items[i].path, XV_PATH))
 			return 2;
 	return 0;
@@ -272,7 +276,7 @@ static int parse_catalog(const unsigned char *p, size_t n, struct xh_node *out)
 		return 6;
 	CALLOC_ARRAY(node.paths, count);
 	for (i = 0; i < count; i++) {
-		if (read_string(&p, &n, path, sizeof(path)) || !xv_stored_path_ok(path))
+		if (read_string(&p, &n, path, sizeof(path)) || !xfile_stored_path_ok(path))
 			goto invalid;
 		node.paths[node.nr_paths++] = xstrdup(path);
 	}
@@ -319,9 +323,9 @@ int xb_start(struct xb_owner **out, const struct xg_remote *remote, struct xh_co
 	if (rc)
 		goto fail;
 	rc = 4;
-	if (xp_load_secret(s->secret) || xf_random(s->gen, 16) || xf_random(s->token, 32))
+	if (xp_device_open(&s->secret) || xf_random(s->gen, 16) || xf_random(s->token, 32))
 		goto fail;
-	xf_public(s->pub, s->secret);
+	xp_device_public(s->pub, s->secret);
 	ref_name(s->offer.name, sizeof(s->offer.name), "offers", s->pub, NULL);
 	rc = current_ref(remote, &s->offer);
 	if (!rc)
@@ -420,7 +424,7 @@ static int service_request(struct xb_owner *s, const struct xg_ref *ref, size_t
 	}
 	if (!fresh(e, "X6Rq", n) || memcmp(e->gen, s->gen, 16))
 		return 0;
-	if (xf_x25519(shared, s->secret, peer))
+	if (xp_device_shared(shared, s->secret, peer))
 		return 0;
 	rc = record_crypt(0, e, n, shared, s->project, s->pub, peer, plain);
 	n -= XB_HEAD;
@@ -540,6 +544,7 @@ void xb_forget(struct xb_owner *s)
 {
 	if (!s)
 		return;
+	xp_device_close(s->secret);
 	xf_wipe(s->catalog.buf, s->catalog.len);
 	strbuf_release(&s->catalog);
 	xf_wipe(s, sizeof(*s));
@@ -591,7 +596,7 @@ static int read_offer(const struct xg_remote *r, struct xg_ref *ref,
 
 static int request_offer(const struct xg_remote *r, const struct xh_config *cfg,
 			 const char *stun, struct xg_route *observed, const struct xg_ref *offer,
-			 const unsigned char secret[32], const unsigned char self[32],
+			 const struct xp_device_key *secret, const unsigned char self[32],
 			 struct joining *j)
 {
 	struct envelope *e;
@@ -622,7 +627,7 @@ static int request_offer(const struct xg_remote *r, const struct xh_config *cfg,
 		j->issue = get_be64(e->issued) > (uint64_t)time(NULL) ? JOIN_FUTURE : JOIN_EXPIRED;
 		return 5;
 	}
-	if (xf_x25519(j->shared, secret, j->pub))
+	if (xp_device_shared(j->shared, secret, j->pub))
 		return 5;
 	memcpy(j->gen, e->gen, 16);
 	if (xf_random(j->challenge, 16))
@@ -759,7 +764,8 @@ int xb_lookup(const struct xg_remote *remote, const struct xh_config *cfg,
 	struct xg_ref refs[XP_MAX_PEERS];
 	struct joining *joins;
 	struct xg_route observed = { { 0 }, { 0 }, 0 };
-	unsigned char secret[32], self[32];
+	struct xp_device_key *secret;
+	unsigned char self[32];
 	size_t nrefs = 0, nr = 0, i, pending;
 	size_t issues[JOIN_ISSUES] = { 0 };
 	int64_t deadline;
@@ -774,9 +780,9 @@ int xb_lookup(const struct xg_remote *remote, const struct xh_config *cfg,
 				"no publisher announcement on origin; run git xfile link on the publisher");
 		return rc ? rc : 5;
 	}
-	if (xp_load_secret(secret))
+	if (xp_device_open(&secret))
 		return 4;
-	xf_public(self, secret);
+	xp_device_public(self, secret);
 	CALLOC_ARRAY(joins, nrefs);
 	for (i = 0; i < nrefs && nr < cap; i++) {
 		rc = request_offer(remote, cfg, stun, &observed, refs+i, secret, self, joins+nr);
@@ -819,7 +825,7 @@ int xb_lookup(const struct xg_remote *remote, const struct xh_config *cfg,
 				error("XFile: %s (%"PRIuMAX")", issue_text[i], (uintmax_t)issues[i]);
 	}
 out:
-	xf_wipe(secret, sizeof(secret));
+	xp_device_close(secret);
 	for (i = 0; i < nr; i++)
 		end_request(remote, joins+i);
 	if (rc) {
diff --git a/xfile/xfbulletin.h b/xfile/transport/xfbulletin.h
similarity index 93%
rename from xfile/xfbulletin.h
rename to xfile/transport/xfbulletin.h
index 3e4efb631f373050ead85c88b7f2eafe0b273b22..01ff5c80f55f6a976dcc409e701b1779eae3049f 100644
--- a/xfile/xfbulletin.h
+++ b/xfile/transport/xfbulletin.h
@@ -2,9 +2,9 @@
 #ifndef XF_BULLETIN_H
 #define XF_BULLETIN_H
 
-#include "xfhub.h"
-#include "xfrgit.h"
-#include "xfrnet.h"
+#include "xfile/transport/xfhub.h"
+#include "xfile/transport/xfrgit.h"
+#include "xfile/transport/xfrnet.h"
 
 struct xb_owner;
 typedef int (*xb_scope_fn)(void *);
diff --git a/xfile/xfgrant.c b/xfile/transport/xfgrant.c
similarity index 87%
rename from xfile/xfgrant.c
rename to xfile/transport/xfgrant.c
index a6f44b148d99980240c8e78d4ba9f5c9009f3dc1..837261089a44cffbbb6f6adbd4b3b41331b00294 100644
--- a/xfile/xfgrant.c
+++ b/xfile/transport/xfgrant.c
@@ -5,7 +5,9 @@
 #ifndef _POSIX_C_SOURCE
 #define _POSIX_C_SOURCE 200809L
 #endif
-#include "xfgrant.h"
+#include "xfile/transport/xfgrant.h"
+#include "xfile/identity/device-key.h"
+#include "xfile/vault/stream.h"
 #include <string.h>
 #include <time.h>
 #include <unistd.h>
@@ -79,7 +81,7 @@ static int match_meta(const struct xv_item *item, void *data)
 
 /* Only an authenticated owner handles these messages. Identity comes from
  * the Noise session, never from the peer-name or public key in its request. */
-int xg_control(const struct xv_ctx *ctx, struct xp_session *s,
+int xg_control(const struct xv_stream *ctx, struct xp_session *s,
 	       const unsigned char *request, size_t n)
 {
 	unsigned char reply[65] = { XG_REFUSED };
@@ -91,7 +93,7 @@ int xg_control(const struct xv_ctx *ctx, struct xp_session *s,
 		return 6;
 	epoch = read64(request + 33);
 	if (request[0] == XG_LEASE && n == 73 && now >= 0 &&
-	    !xv_permit(ctx, s->remote, request + 41, request + 1, request + 17, epoch, &expiry)) {
+	    !xvs_permit(ctx, s->remote, request + 41, request + 1, request + 17, epoch, &expiry)) {
 		uint64_t end = (uint64_t)now + LEASE_SECONDS;
 		if (expiry && expiry < end)
 			end = expiry;
@@ -102,10 +104,10 @@ int xg_control(const struct xv_ctx *ctx, struct xp_session *s,
 		}
 	} else if (request[0] == XG_ISSUE && n == 105) {
 		struct verify_meta v = { request + 1, NULL, request + 41, NULL, 0 };
-		if (!xv_list(ctx, s->remote, match_meta, &v) && v.matched &&
-		    !xv_permit(ctx, request + 73, s->remote, request + 1, request + 17, epoch, &expiry) &&
-		    !xv_export(ctx, s->remote, request + 1, request + 17, epoch, &fd, reply + 1)) {
-			if (!xv_digest(ctx, s->remote, request + 1, request + 17, epoch, reply + 33)) {
+		if (!xvs_list(ctx, s->remote, match_meta, &v) && v.matched &&
+		    !xvs_permit(ctx, request + 73, s->remote, request + 1, request + 17, epoch, &expiry) &&
+		    !xvs_export(ctx, s->remote, request + 1, request + 17, epoch, &fd, reply + 1)) {
+			if (!xvs_digest(ctx, s->remote, request + 1, request + 17, epoch, reply + 33)) {
 				reply[0] = XG_MATERIAL;
 				reply_size = 65;
 			}
@@ -166,7 +168,7 @@ static uint64_t monotonic_seconds(void)
 	return (uint64_t)t.tv_sec;
 }
 
-static int authorize_locked(struct lease_group *group, const struct xp_profile *p, const unsigned char sk[32],
+static int authorize_locked(struct lease_group *group, const struct xp_profile *p, const struct xp_device_key *sk,
 		 const unsigned char recipient[32], const struct xv_item *item, int force)
 {
 	struct lease_scope scope;
@@ -184,7 +186,7 @@ static int authorize_locked(struct lease_group *group, const struct xp_profile *
 	memcpy(scope.owner, item->owner, 32);
 	/* The serving process pins its static identity at startup; profile
 	 * reloads can remove trust, but cannot change its key mid-session. */
-	xf_sha256(sk, 32, scope.delegate);
+	xp_device_lease_id(sk, scope.delegate);
 	memcpy(scope.recipient, recipient, 32);
 	tuple(scope.id, item);
 	for (i = 0; i < LEASE_SLOTS / LEASE_GROUPS; i++) {
@@ -242,7 +244,7 @@ static int authorize_locked(struct lease_group *group, const struct xp_profile *
 
 /* Serialize approvals and denials for a scope; unrelated shards never wait for
  * this owner's network. No cache entry pointer crosses the shard boundary. */
-int xg_authorize(const struct xp_profile *p, const unsigned char sk[32],
+int xg_authorize(const struct xp_profile *p, const struct xp_device_key *sk,
 		 const unsigned char recipient[32], const struct xv_item *item, int force)
 {
 	unsigned index = (recipient[0] ^ item->share[0] ^ item->owner[0]) % LEASE_GROUPS;
@@ -260,19 +262,19 @@ int xg_authorize(const struct xp_profile *p, const unsigned char sk[32],
 }
 /* The owner's permit and the serving device's own subscription are both
  * live. An already-open immutable descriptor cannot bypass local withdrawal. */
-int xg_may_send(const struct xv_ctx *ctx, const struct xp_profile *p, const unsigned char sk[32],
+int xg_may_send(const struct xv_stream *ctx, const struct xp_profile *p, const struct xp_device_key *sk,
 		const unsigned char recipient[32], const struct xv_item *item, int force)
 {
 	int fd = -1;
 	int rc = xg_authorize(p, sk, recipient, item, force);
 	if (!rc)
-		rc = xv_cached(ctx, item->owner, item->share, item->version, item->epoch, &fd, NULL);
+		rc = xvs_cached(ctx, item->owner, item->share, item->version, item->epoch, &fd, NULL);
 	if (fd >= 0)
 		close(fd);
 	return rc;
 }
-int xg_recipient_key(const struct xv_ctx *ctx, const struct xp_profile *profile,
-		     const unsigned char sk[32], const unsigned char delegate[32],
+int xg_recipient_key(const struct xv_stream *ctx, const struct xp_profile *profile,
+		     const struct xp_device_key *sk, const unsigned char delegate[32],
 		     struct xv_item *item, unsigned char key[32])
 {
 	const struct xp_node *owner = known_owner(profile, item->owner);
@@ -290,9 +292,9 @@ int xg_recipient_key(const struct xv_ctx *ctx, const struct xp_profile *profile,
 		/* A disconnected owner cannot introduce a key OR a path. The
 		 * only permitted fallback is previously authenticated local state. */
 		struct verify_meta v = { req + 1, item->owner, req + 41, item->digest, 0 };
-		if (xv_list(ctx, NULL, match_meta, &v) || !v.matched)
+		if (xvs_list(ctx, NULL, match_meta, &v) || !v.matched)
 			return 5;
-		rc = xv_cached(ctx, item->owner, item->share, item->version, item->epoch, &fd, key);
+		rc = xvs_cached(ctx, item->owner, item->share, item->version, item->epoch, &fd, key);
 		if (!rc)
 			close(fd);
 		return rc;
diff --git a/xfile/xfgrant.h b/xfile/transport/xfgrant.h
similarity index 51%
rename from xfile/xfgrant.h
rename to xfile/transport/xfgrant.h
index 9fd755c04ccb92ca0d44348dfbf415ebfbccdace..a6aa0a8cceddfde49a0fe744f8d49ca162fc5b1d 100644
--- a/xfile/xfgrant.h
+++ b/xfile/transport/xfgrant.h
@@ -1,7 +1,8 @@
 /* SPDX-License-Identifier: GPL-2.0-only */
 #ifndef XFILE_GRANT_H
 #define XFILE_GRANT_H
-#include "xfpeer_int.h"
+#include "xfile/transport/xfpeer_int.h"
+#include "xfile/identity/device-key.h"
 
 enum xg_packet {
 	XG_LEASE = 32,
@@ -13,16 +14,16 @@ enum xg_packet {
 	XG_NO_KEY
 };
 int xp_connect_session(struct xp_session *s, const struct xp_profile *profile,
-		       const struct xp_node *node, const unsigned char sk[32]);
+		       const struct xp_node *node, const struct xp_device_key *sk);
 void xp_disconnect(struct xp_session *s);
-int xg_control(const struct xv_ctx *ctx, struct xp_session *s,
+int xg_control(const struct xv_stream *ctx, struct xp_session *s,
 	       const unsigned char *request, size_t n);
-int xg_authorize(const struct xp_profile *p, const unsigned char sk[32],
+int xg_authorize(const struct xp_profile *p, const struct xp_device_key *sk,
 		 const unsigned char recipient[32], const struct xv_item *item,
 		 int force);
-int xg_may_send(const struct xv_ctx *, const struct xp_profile *, const unsigned char sk[32],
+int xg_may_send(const struct xv_stream *, const struct xp_profile *, const struct xp_device_key *sk,
 		const unsigned char recipient[32], const struct xv_item *, int force);
-int xg_recipient_key(const struct xv_ctx *ctx, const struct xp_profile *profile,
-		     const unsigned char sk[32], const unsigned char delegate[32],
+int xg_recipient_key(const struct xv_stream *ctx, const struct xp_profile *profile,
+		     const struct xp_device_key *sk, const unsigned char delegate[32],
 		     struct xv_item *item, unsigned char key[32]);
 #endif
diff --git a/xfile/xfhub.c b/xfile/transport/xfhub.c
similarity index 96%
rename from xfile/xfhub.c
rename to xfile/transport/xfhub.c
index add0c433560d95c52bc70042b0f45d3a8ebf80ff..dc1d0d1050054a1ccfd5d160a78386e97a7a1620 100644
--- a/xfile/xfhub.c
+++ b/xfile/transport/xfhub.c
@@ -6,9 +6,10 @@
 #ifndef _POSIX_C_SOURCE
 # define _POSIX_C_SOURCE 200809L
 #endif
-#include "xfhub.h"
-#include "xflan.h"
-#include "xfrelay.h"
+#include "xfile/transport/xfhub.h"
+#include "xfile/identity/device-key.h"
+#include "xfile/transport/xflan.h"
+#include "xfile/transport/xfrelay.h"
 #include <arpa/inet.h>
 #include <errno.h>
 #include <fcntl.h>
@@ -36,7 +37,7 @@ void xh_admission(const unsigned char group_token[32], unsigned char verifier[32
 }
 
 static int hub_handshake(struct xp_session *s, int fd, int initiator,
-			 const unsigned char secret[32], const unsigned char pub[32],
+			 const struct xp_device_key *secret, const unsigned char pub[32],
 			 const unsigned char workspace[16])
 {
 	static const char label[] = "git-xfile/5 rendezvous control";
@@ -45,7 +46,7 @@ static int hub_handshake(struct xp_session *s, int fd, int initiator,
 	if (now < 0)
 		return 6;
 	xf_hmac(workspace, 16, label, sizeof(label) - 1, context);
-	return xp_handshake_until(s, fd, initiator, secret, pub, context, now + CONTROL_MS);
+	return xp_device_handshake(s, fd, initiator, secret, pub, context, now + CONTROL_MS);
 }
 
 static int socket_ip(int fd, int peer, char out[ADDRESS_LEN])
@@ -105,11 +106,12 @@ static int request(const struct xh_config *c, unsigned char op, const char *name
 		   size_t *count, int *stream)
 {
 	struct xp_session s = { 0 };
-	unsigned char secret[32] = { 0 }, wire[PREFIX_LEN + OFFER_LEN] = { 'X', 'H', '5' };
+	struct xp_device_key *secret;
+	unsigned char wire[PREFIX_LEN + OFFER_LEN] = { 'X', 'H', '5' };
 	unsigned char reply[MAX_REPLY];
 	size_t len = PREFIX_LEN, n, i;
 	int fd = -1, rc = 4;
-	if (xp_load_secret(secret) || strncmp(c->endpoint, "tcp:", 4))
+	if (xp_device_open(&secret) || strncmp(c->endpoint, "tcp:", 4))
 		goto done;
 	fd = xp_socket_open(c->endpoint, 0);
 	rc = 5;
@@ -166,7 +168,7 @@ static int request(const struct xh_config *c, unsigned char op, const char *name
 done:
 	if (fd >= 0)
 		close(fd);
-	xf_wipe(secret, sizeof(secret));
+	xp_device_close(secret);
 	xf_wipe(wire, sizeof(wire));
 	xf_wipe(&s, sizeof(s));
 	return rc;
@@ -218,7 +220,8 @@ struct worker {
 };
 
 struct hub {
-	const unsigned char *secret, *verifier, *workspace;
+	const struct xp_device_key *secret;
+	const unsigned char *verifier, *workspace;
 	pthread_mutex_t lock;
 	pthread_cond_t drained;
 	struct lease leases[HUB_SLOTS];
@@ -540,7 +543,7 @@ static void stop(struct hub *h)
 }
 #endif
 
-int xh_run(const char *listen, const unsigned char server_secret[32],
+int xh_run(const char *listen, const struct xp_device_key *server_secret,
 	   const unsigned char verifier[32], const unsigned char workspace[16])
 {
 #ifndef NO_PTHREADS
diff --git a/xfile/xfhub.h b/xfile/transport/xfhub.h
similarity index 91%
rename from xfile/xfhub.h
rename to xfile/transport/xfhub.h
index 5e141cfa6005771e6d810afd74050e74eb564995..41139d9cca8b2e0efcc425927955faa67782a8be 100644
--- a/xfile/xfhub.h
+++ b/xfile/transport/xfhub.h
@@ -2,7 +2,8 @@
 #ifndef XF_HUB_H
 #define XF_HUB_H
 
-#include "xfpeer_int.h"
+#include "xfile/transport/xfpeer_int.h"
+#include "xfile/identity/device-key.h"
 
 struct xh_config {
 	char endpoint[XP_ENDPOINT];
@@ -38,7 +39,7 @@ int xh_list(const struct xh_config *, struct xh_node out[XP_MAX_PEERS], size_t *
 int xh_online(const struct xh_config *, const char *name);
 int xh_offer(const struct xh_config *, const char *name, uint16_t port);
 int xh_dial(const struct xh_config *, const unsigned char target[32]);
-int xh_run(const char *listen, const unsigned char server_secret[32],
+int xh_run(const char *listen, const struct xp_device_key *server_secret,
 	   const unsigned char verifier[32], const unsigned char workspace[16]);
 
 #endif
diff --git a/xfile/xfinvite.c b/xfile/transport/xfinvite.c
similarity index 86%
rename from xfile/xfinvite.c
rename to xfile/transport/xfinvite.c
index 4a9b7500a33a59363bd2b7237f21ed63bd8b705b..157fa39ccf5da2c0a91f4f48491e8a33be69a6c9 100644
--- a/xfile/xfinvite.c
+++ b/xfile/transport/xfinvite.c
@@ -3,11 +3,13 @@
  * session fingerprints or a one-time 128-bit bearer code. Both modes prove
  * possession of both static keys with Noise before authorizing content. */
 #include "git-compat-util.h"
+#include "gettext.h"
 #include "strbuf.h"
 #include "compat/terminal.h"
-#include "xfinvite.h"
-#include "xflan.h"
-#include "xfrelay.h"
+#include "xfile/transport/xfinvite.h"
+#include "xfile/identity/device-key.h"
+#include "xfile/transport/xflan.h"
+#include "xfile/transport/xfrelay.h"
 #include <arpa/inet.h>
 #include <poll.h>
 #include <sys/socket.h>
@@ -144,6 +146,26 @@ static void comparison_string(const struct xp_session *s, int client,
 	xf_wipe(digest, sizeof(digest));
 }
 
+/*
+ * Some terminals provide a controlling terminal on stdin but no usable
+ * /dev/tty. Only accept a read/write descriptor for the foreground group.
+ * Never accept an invitation code or confirmation from a pipe or file.
+ */
+static int pairing_terminal(void)
+{
+	int fd, flags;
+
+	if (!isatty(STDIN_FILENO) || tcgetpgrp(STDIN_FILENO) != getpgrp())
+		return -1;
+	fd = open("/dev/tty", O_RDWR | O_NONBLOCK | O_CLOEXEC);
+	if (fd >= 0)
+		return fd;
+	flags = fcntl(STDIN_FILENO, F_GETFL);
+	if (flags < 0 || (flags & O_ACCMODE) != O_RDWR)
+		return -1;
+	return dup(STDIN_FILENO);
+}
+
 /* Read the user's own TTY and the authenticated peer in either order.
  * A peer refusal interrupts the local prompt and EOF never implies consent. */
 static int confirm_comparison(struct xp_session *s, int client,
@@ -160,8 +182,11 @@ static int confirm_comparison(struct xp_session *s, int client,
 	s->deadline_ms = now + XI_CONFIRM_MS;
 	if (end && end < s->deadline_ms)
 		s->deadline_ms = end;
-	if (!isatty(STDIN_FILENO) || (tty = open("/dev/tty", O_RDWR | O_NONBLOCK | O_CLOEXEC)) < 0)
+	tty = pairing_terminal();
+	if (tty < 0) {
+		error(_("XFile pairing requires a foreground terminal"));
 		return 5;
+	}
 	/* Discard input left over from an earlier, refused attempt. */
 	if (tcflush(tty, TCIFLUSH))
 		goto out;
@@ -213,7 +238,8 @@ static int confirm_comparison(struct xp_session *s, int client,
 
 struct invitation {
 	struct owner_intro intro;
-	unsigned char secret[32], token[16];
+	struct xp_device_key *secret;
+	unsigned char token[16];
 };
 
 /* `used` is set BEFORE invoking a callback which may have persistent effects.
@@ -233,7 +259,7 @@ static int serve_invitation(int fd, const struct invitation *o, xi_accept_fn sav
 	    !xi_alias_ok(id.alias) || !strcmp(id.alias, intro.id.alias) ||
 	    memcmp(id.origin, intro.id.origin, 32) || !memcmp(id.pub, intro.id.pub, 32) ||
 	    introduction_io(fd, 1, keys + 32, &intro, sizeof(intro), deadline) ||
-	    xp_handshake_until(&s, fd, 0, o->secret, NULL, intro.workspace, deadline) ||
+	    xp_device_handshake(&s, fd, 0, o->secret, NULL, intro.workspace, deadline) ||
 	    memcmp(s.remote, id.pub, 32) || expired(deadline))
 		goto out;
 	if (compare) {
@@ -271,15 +297,15 @@ static int serve_invitation(int fd, const struct invitation *o, xi_accept_fn sav
 static int show_code(const unsigned char token[16])
 {
 	char code[33];
-	FILE *tty;
+	int tty = pairing_terminal();
 	int rc;
-	if (!isatty(STDIN_FILENO) || !(tty = fopen("/dev/tty", "w")))
+
+	if (tty < 0)
 		return 5;
 	xp_hex(token, 16, code);
-	rc = fprintf(tty, "Invitation code: %s\nValid for five minutes and one device. "
+	rc = dprintf(tty, "Invitation code: %s\nValid for five minutes and one device. "
 		     "Give this code only to the intended recipient.\n", code) < 0 ? 7 : 0;
-	if (fclose(tty))
-		rc = 7;
+	close(tty);
 	xf_wipe(code, sizeof(code));
 	return rc;
 }
@@ -301,7 +327,7 @@ int xi_offer(const char *requested, unsigned invite_port, unsigned data_port,
 		return 2;
 	if (!isatty(STDIN_FILENO))
 		return 5;
-	rc = xp_load_secret(o.secret);
+	rc = xp_device_open(&o.secret);
 	if (rc)
 		goto out;
 	memcpy(o.intro.id.alias, alias, strlen(alias) + 1);
@@ -309,7 +335,7 @@ int xi_offer(const char *requested, unsigned invite_port, unsigned data_port,
 	memcpy(o.intro.workspace, workspace, 16);
 	o.intro.port[0] = (unsigned char)(data_port >> 8);
 	o.intro.port[1] = (unsigned char)data_port;
-	xf_public(o.intro.id.pub, o.secret);
+	xp_device_public(o.intro.id.pub, o.secret);
 	rc = 7;
 	if (!compare && xf_random(o.token, sizeof(o.token)))
 		goto out;
@@ -385,21 +411,45 @@ int xi_offer(const char *requested, unsigned invite_port, unsigned data_port,
 		close(discovery);
 	if (listener >= 0)
 		close(listener);
+	xp_device_close(o.secret);
 	xf_wipe(&o, sizeof(o));
 	return rc;
 }
 
 static int enter_code(unsigned char token[16])
 {
-	char *text;
-	int rc;
-	if (!isatty(STDIN_FILENO))
-		return 5;
-	text = git_terminal_prompt("Invitation code (Enter to cancel): ", 0);
-	if (!text || !*text)
+	struct termios term;
+	char line[2 * 16 + 2];
+	ssize_t n;
+	int tty = pairing_terminal();
+	int rc = 5;
+
+	if (tty < 0)
 		return 5;
-	rc = xp_decode_hex(text, token, 16) ? 2 : 0;
-	xf_wipe(text, strlen(text));
+	/* Git restores the terminal on signals as well as on normal exit. */
+	if (save_term(SAVE_TERM_STDIN))
+		goto out;
+	if (tcgetattr(STDIN_FILENO, &term))
+		goto restore;
+	term.c_lflag |= ICANON;
+	term.c_lflag &= ~(ECHO | ECHONL);
+	if (tcsetattr(STDIN_FILENO, TCSAFLUSH, &term) ||
+	    dprintf(tty, "Invitation code (Enter to cancel): ") < 0)
+		goto restore;
+	n = xread(STDIN_FILENO, line, sizeof(line));
+	if (n > 1) {
+		rc = 2;
+		if (n == (ssize_t)sizeof(line) - 1 && line[n - 1] == '\n') {
+			line[n - 1] = 0;
+			rc = xp_decode_hex(line, token, 16) ? 2 : 0;
+		}
+	}
+	xf_wipe(line, sizeof(line));
+	(void)dprintf(tty, "\n");
+restore:
+	restore_term();
+out:
+	close(tty);
 	return rc;
 }
 
@@ -411,7 +461,8 @@ int xi_join(const char *endpoint, const char *alias, const unsigned char origin[
 	struct xp_session s;
 	struct xp_node peer = { 0 };
 	struct in_addr address;
-	unsigned char secret[32], token[16], keys[64], response;
+	struct xp_device_key *secret = NULL;
+	unsigned char token[16], keys[64], response;
 	char host[16], invite_port[6];
 	unsigned port;
 	int64_t deadline;
@@ -425,7 +476,7 @@ int xi_join(const char *endpoint, const char *alias, const unsigned char origin[
 	rc = compare ? 0 : enter_code(token);
 	if (rc)
 		goto out;
-	rc = xp_load_secret(secret);
+	rc = xp_device_open(&secret);
 	if (rc)
 		goto out;
 	fd = xp_socket_open(endpoint, 0);
@@ -434,7 +485,7 @@ int xi_join(const char *endpoint, const char *alias, const unsigned char origin[
 		goto out;
 	memcpy(id.alias, alias, strlen(alias) + 1);
 	memcpy(id.origin, origin, 32);
-	xf_public(id.pub, secret);
+	xp_device_public(id.pub, secret);
 	rc = 6;
 	deadline = xp_monotonic_ms();
 	if (deadline < 0)
@@ -447,13 +498,12 @@ int xi_join(const char *endpoint, const char *alias, const unsigned char origin[
 	    !strcmp(owner.id.alias, alias) || !memcmp(owner.id.pub, id.pub, 32))
 		goto out;
 	port = ((unsigned)owner.port[0] << 8) | owner.port[1];
-	if (!port || xp_handshake_until(&s, fd, 1, secret, owner.id.pub, owner.workspace, deadline))
+	if (!port || xp_device_handshake(&s, fd, 1, secret, owner.id.pub, owner.workspace, deadline))
 		goto out;
 	if (compare) {
 		rc = confirm_comparison(&s, 1, &id, &owner, 0);
 		if (rc)
 			goto out;
-		rc = 6;
 	}
 	memcpy(peer.pub, owner.id.pub, 32);
 	memcpy(peer.alias, owner.id.alias, strlen(owner.id.alias) + 1);
@@ -478,7 +528,7 @@ int xi_join(const char *endpoint, const char *alias, const unsigned char origin[
 out:
 	if (fd >= 0)
 		close(fd);
-	xf_wipe(secret, sizeof(secret));
+	xp_device_close(secret);
 	xf_wipe(token, sizeof(token));
 	xf_wipe(keys, sizeof(keys));
 	xf_wipe(&s, sizeof(s));
diff --git a/xfile/xfinvite.h b/xfile/transport/xfinvite.h
similarity index 95%
rename from xfile/xfinvite.h
rename to xfile/transport/xfinvite.h
index 849c314fa3d2f8dda986226c03a5d0b1c2b00f88..32a4ea9f08c50cd37798315a3a21650dda6b567d 100644
--- a/xfile/xfinvite.h
+++ b/xfile/transport/xfinvite.h
@@ -2,7 +2,7 @@
 #ifndef XF_INVITE_H
 #define XF_INVITE_H
 
-#include "xfpeer_int.h"
+#include "xfile/transport/xfpeer_int.h"
 
 #define XI_MAX 12
 #define XI_DEFAULT_INVITE_PORT 47361
diff --git a/xfile/xflan.c b/xfile/transport/xflan.c
similarity index 97%
rename from xfile/xflan.c
rename to xfile/transport/xflan.c
index 2ba507c37bfc65a63b0c907d71d6ad18de423f09..8e5b6623890d5041a72ca00ead8e37247c0a2589 100644
--- a/xfile/xflan.c
+++ b/xfile/transport/xflan.c
@@ -7,9 +7,10 @@
 #ifndef _POSIX_C_SOURCE
 # define _POSIX_C_SOURCE 200809L
 #endif
-#include "xflan.h"
-#include "xfinvite.h"
-#include "xfrelay.h"
+#include "xfile/transport/xflan.h"
+#include "xfile/identity/device-key.h"
+#include "xfile/transport/xfinvite.h"
+#include "xfile/transport/xfrelay.h"
 #include <arpa/inet.h>
 #include <netinet/in.h>
 #include <sys/socket.h>
@@ -214,7 +215,7 @@ static size_t routes(const char *interface, char out[DISC_MAX][64])
 	close(fd);
 	return count;
 }
-void xp_lan_resolve(struct xp_profile *p, const unsigned char sk[32])
+void xp_lan_resolve(struct xp_profile *p, const struct xp_device_key *sk)
 {
 	char eps[DISC_MAX][64];
 	size_t i, j, count;
@@ -234,12 +235,11 @@ void xp_lan_resolve(struct xp_profile *p, const unsigned char sk[32])
 		for (j = 0; j < count && milliseconds() < deadline; j++) {
 			struct xp_session s;
 			int fd = xp_socket_open(eps[j], 0), rc;
-			struct timeval timeout = { 0, 500000 };
+			int64_t now = xp_monotonic_ms();
 			if (fd < 0)
 				continue;
-			setsockopt(fd, SOL_SOCKET, SO_RCVTIMEO, &timeout, sizeof(timeout));
-			setsockopt(fd, SOL_SOCKET, SO_SNDTIMEO, &timeout, sizeof(timeout));
-			rc = xp_handshake(&s, fd, 1, sk, p->nodes[i].pub, p->workspace);
+			rc = now < 0 || xp_device_handshake(&s, fd, 1, sk, p->nodes[i].pub,
+							     p->workspace, now + 500);
 			xf_wipe(&s, sizeof(s));
 			close(fd);
 			if (!rc) {
diff --git a/xfile/xflan.h b/xfile/transport/xflan.h
similarity index 79%
rename from xfile/xflan.h
rename to xfile/transport/xflan.h
index 9c59801a6ec47d970ec8a1af8f6d5c1a53265a53..2936d22f0a7d6dcd2aa97c30390da8520ad6def1 100644
--- a/xfile/xflan.h
+++ b/xfile/transport/xflan.h
@@ -1,9 +1,10 @@
 #ifndef XF_LAN_H
 #define XF_LAN_H
-#include "xfpeer_int.h"
+#include "xfile/transport/xfpeer_int.h"
+#include "xfile/identity/device-key.h"
 int xp_lan_open(const struct xp_profile *);
 int xp_lan_accept(int listener, int discovery_fd, const struct xp_profile *);
-void xp_lan_resolve(struct xp_profile *, const unsigned char sk[32]);
+void xp_lan_resolve(struct xp_profile *, const struct xp_device_key *sk);
 /* Invitation multicast is scoped separately from existing paired discovery. */
 int xi_interface(const char *requested, char out[16]);
 int xi_lan_open(const char *iface);
diff --git a/xfile/xflink-transport.c b/xfile/transport/xflink-transport.c
similarity index 90%
rename from xfile/xflink-transport.c
rename to xfile/transport/xflink-transport.c
index eb64130effe8087121ecad4d1fdd87387165fd84..0caff8980b91bdc3fd8fa5c37782643b3dc6ab64 100644
--- a/xfile/xflink-transport.c
+++ b/xfile/transport/xflink-transport.c
@@ -5,9 +5,10 @@
 #ifndef _POSIX_C_SOURCE
 #define _POSIX_C_SOURCE 200809L
 #endif
-#include "xflink-transport.h"
-#include "xfrelay.h"
-#include "xfrnet.h"
+#include "xfile/transport/xflink-transport.h"
+#include "xfile/identity/device-key.h"
+#include "xfile/transport/xfrelay.h"
+#include "xfile/transport/xfrnet.h"
 #include <arpa/inet.h>
 #include <fcntl.h>
 #include <ifaddrs.h>
@@ -62,18 +63,18 @@ static int group_handshake(struct xp_session *s, const struct xh_config *cfg, in
 }
 
 static int establish(struct xp_session *s, int fd, const struct xh_config *cfg,
-		     const unsigned char secret[32], const unsigned char *target,
+		     const struct xp_device_key *secret, const unsigned char *target,
 		     int timeout_ms)
 {
 	int64_t now = xp_monotonic_ms();
-	if (now < 0 || xp_handshake_until(s, fd, !!target, secret, target,
+	if (now < 0 || xp_device_handshake(s, fd, !!target, secret, target,
 					  cfg->workspace, now + timeout_ms))
 		return 6;
 	return group_handshake(s, cfg, !!target);
 }
 
 int xp_link_accept(struct xp_session *s, int fd, const struct xh_config *cfg,
-		   const unsigned char secret[32])
+		   const struct xp_device_key *secret)
 {
 	return establish(s, fd, cfg, secret, NULL, 10000);
 }
@@ -113,7 +114,7 @@ static int on_link(const char *text)
 }
 
 static int candidate(struct xp_session *s, const char *address, uint16_t port,
-		     const struct xh_config *cfg, const unsigned char secret[32],
+		     const struct xh_config *cfg, const struct xp_device_key *secret,
 		     const unsigned char pub[32])
 {
 	unsigned char raw[16];
@@ -136,7 +137,7 @@ static int candidate(struct xp_session *s, const char *address, uint16_t port,
 }
 
 static int git_candidate(struct xp_session *s, const char *addr, const struct xh_node *src,
-			 const struct xh_config *cfg, const unsigned char sk[32])
+			 const struct xh_config *cfg, const struct xp_device_key *sk)
 {
 	int fd = xn_dial(addr, src->port);
 	if (fd < 0)
@@ -148,7 +149,7 @@ static int git_candidate(struct xp_session *s, const char *addr, const struct xh
 }
 
 static int git_reverse(struct xp_session *s, const struct xh_node *src,
-		       const struct xh_config *cfg, const unsigned char sk[32], int *kind)
+		       const struct xh_config *cfg, const struct xp_device_key *sk, int *kind)
 {
 	int fd = xn_reverse_take(src, sk);
 	if (fd < 0)
@@ -163,7 +164,7 @@ static int git_reverse(struct xp_session *s, const struct xh_node *src,
 }
 
 static int git_connect(struct xp_session *s, const struct xh_config *base,
-		       const struct xh_node *src, const unsigned char sk[32],
+		       const struct xh_node *src, const struct xp_device_key *sk,
 		       int prefer_reverse, int *kind)
 {
 	struct xh_config cfg = *base;
@@ -183,7 +184,7 @@ static int git_connect(struct xp_session *s, const struct xh_config *base,
 }
 
 int xp_link_connect(struct xp_session *s, const struct xp_profile *p,
-		    const struct xp_node *node, const unsigned char secret[32], int *relayed)
+		    const struct xp_node *node, const struct xp_device_key *secret, int *relayed)
 {
 	const struct xh_node *peer = p->linked_nodes + (node - p->nodes);
 	int fd, rc;
diff --git a/xfile/xflink-transport.h b/xfile/transport/xflink-transport.h
similarity index 61%
rename from xfile/xflink-transport.h
rename to xfile/transport/xflink-transport.h
index b020dc5a53c104b868afb889cce8ce29c6e3853c..84a93c940745fa2b7493959c7aba211ad308950e 100644
--- a/xfile/xflink-transport.h
+++ b/xfile/transport/xflink-transport.h
@@ -1,13 +1,14 @@
 /* SPDX-License-Identifier: GPL-2.0-only */
 #ifndef XF_LINK_TRANSPORT_H
 #define XF_LINK_TRANSPORT_H
-#include "xfhub.h"
+#include "xfile/transport/xfhub.h"
+#include "xfile/identity/device-key.h"
 
 #define XP_LINK_BACKLOG 16
 
 int xp_link_accept(struct xp_session *s, int fd, const struct xh_config *cfg,
-		   const unsigned char secret[32]);
+		   const struct xp_device_key *secret);
 int xp_link_connect(struct xp_session *s, const struct xp_profile *p,
-		    const struct xp_node *node, const unsigned char secret[32], int *relayed);
+		    const struct xp_node *node, const struct xp_device_key *secret, int *relayed);
 int xp_link_listen(uint16_t *port);
 #endif
diff --git a/xfile/xfpeer.c b/xfile/transport/xfpeer.c
similarity index 75%
rename from xfile/xfpeer.c
rename to xfile/transport/xfpeer.c
index f9bbdbb77c7456833d73822df6ea99ce3f123e9b..0aac292d71990b88a97f2344c6c3e3efd19320c9 100644
--- a/xfile/xfpeer.c
+++ b/xfile/transport/xfpeer.c
@@ -1,15 +1,18 @@
-#include "posix-dir.h"
-#include "xfpeer_int.h"
-#include "xflink-transport.h"
-#include "xfrnet.h"
-#include "xfunicode.h"
-#include "xfrate.h"
-#include "xfrelay.h"
-#include "xfgrant.h"
-#include "xflan.h"
-#include "xfkeychain.h"
-#include "xfrange.h"
-#include "xfrate.h"
+#include "xfile/core/posix-dir.h"
+#include "xfile/identity/device-key.h"
+#include "xfile/protect/validate.h"
+#include "xfile/vault/stream.h"
+#include "xfile/core/item.h"
+#include "xfile/transport/xfpeer_int.h"
+#include "xfile/transport/xflink-transport.h"
+#include "xfile/transport/xfrnet.h"
+#include "xfile/protect/xfunicode.h"
+#include "xfile/transport/xfrate.h"
+#include "xfile/transport/xfrelay.h"
+#include "xfile/transport/xfturn.h"
+#include "xfile/transport/xfgrant.h"
+#include "xfile/transport/xflan.h"
+#include "xfile/transport/xfrange.h"
 #ifndef NO_PTHREADS
 #include <pthread.h>
 #endif
@@ -233,15 +236,12 @@ struct listed_item {
 struct listing {
 	struct listed_item *first, **tail;
 	size_t count, bytes;
-	int received_only;
 };
 static int enqueue_item(const struct xv_item *item, void *opaque)
 {
 	struct listing *l = opaque;
 	struct listed_item *n;
 	size_t len = strlen(item->path);
-	if (l->received_only && !item->received)
-		return 0;
 	if (!len || len >= XV_PATH || l->count >= 100000 || l->bytes + len >= MAX_LIST_BYTES)
 		return 6;
 	n = malloc(sizeof(*n) + len + 1);
@@ -263,18 +263,17 @@ static int enqueue_item(const struct xv_item *item, void *opaque)
 	l->bytes += len;
 	return 0;
 }
-static int send_listing(const struct xv_ctx *ctx, struct xp_session *s, const struct xp_profile *p,
-			const unsigned char sk[32], const unsigned char pk[32])
+static int send_listing(const struct xv_stream *ctx, struct xp_session *s, const struct xp_profile *p,
+			const struct xp_device_key *sk, const unsigned char pk[32])
 {
 	struct listing l = { 0 };
 	struct listed_item *node, *next;
 	unsigned char msg[OFFER_HEADER + XV_PATH];
 	int rc;
 	l.tail = &l.first;
-	rc = xv_list(ctx, s->remote, enqueue_item, &l);
-	l.received_only = 1;
-	if (!rc && !ctx->link)
-		rc = xv_list(ctx, NULL, enqueue_item, &l);
+	rc = xvs_list(ctx, s->remote, enqueue_item, &l);
+	if (!rc && !xvs_scoped(ctx))
+		rc = xvs_list(ctx, NULL, enqueue_item, &l);
 	/* No local vault lock spans a network call to an owner or recipient. */
 	for (node = l.first; node; node = next) {
 		int policy = 5;
@@ -288,7 +287,7 @@ static int send_listing(const struct xv_ctx *ctx, struct xp_session *s, const st
 			item.expires = node->expires;
 			policy = xg_may_send(ctx, p, sk, s->remote, &item, 1);
 		} else if (!rc) {
-			policy = xv_allowed(ctx, s->remote, node->share, node->version, node->epoch);
+			policy = xvs_allowed(ctx, s->remote, node->share, node->version, node->epoch);
 		}
 		if (policy && policy != 5)
 			rc = policy;
@@ -313,6 +312,126 @@ static int send_code(struct xp_session *s, unsigned char code)
 {
 	return xp_send(s, &code, 1);
 }
+
+/*
+ * One optional, authenticated status stream per selected snapshot. It has
+ * no authority over a data stream. Only the receiver knows the outcome of
+ * verification and installation. Never infer that outcome from bytes sent.
+ */
+enum report_code {
+	REPORT_OPEN = 64, REPORT_ACCEPT,
+	/* Subsequent one-byte reports use 0..100 for verified percentages. */
+	REPORT_READY = 101, REPORT_SEALED, REPORT_CONFLICT, REPORT_UNAVAILABLE,
+	REPORT_INVALID, REPORT_IO, REPORT_FAILED, REPORT_CACHE
+};
+
+static void menu_text(const char *text);
+
+#ifndef NO_PTHREADS
+static const char *report_result(unsigned char event)
+{
+	switch (event) {
+	case REPORT_READY: return "Confirmed: ready in worktree";
+	case REPORT_SEALED: return "Confirmed: saved encrypted snapshot only";
+	case REPORT_CONFLICT: return "Failed: path or worktree conflict on receiver";
+	case REPORT_UNAVAILABLE: return "Failed: source or authorization unavailable";
+	case REPORT_INVALID: return "Failed: verification or protocol error";
+	case REPORT_IO: return "Failed: storage or I/O error on receiver";
+	case REPORT_FAILED: return "Transfer failed on receiver";
+	default: return NULL;
+	}
+}
+
+static void show_report(const char *peer, const struct xv_item *item,
+			int percent, const char *message, int final)
+{
+	int tty = isatty(STDERR_FILENO);
+
+	/* Keep a whole update together when several workers print at once. */
+	flockfile(stderr);
+	if (tty)
+		fputs("\r\033[K", stderr);
+	fprintf(stderr, "[%s] ", peer);
+	menu_text(item->path);
+	if (percent >= 0)
+		fprintf(stderr, "  %3d%%", percent);
+	if (message)
+		fprintf(stderr, "  %s", message);
+	if (percent >= 0 && percent < 100 && !final) {
+		if (item->bytes >= 1024 * 1024)
+			fprintf(stderr, " (%.1f MiB)", (double)item->bytes / (1024 * 1024));
+		else
+			fprintf(stderr, " (%" PRIu64 " bytes)", item->bytes);
+	}
+	if (final || !tty)
+		fputc('\n', stderr);
+	fflush(stderr);
+	funlockfile(stderr);
+}
+
+static int serve_report(const struct xv_stream *ctx, struct xp_session *s,
+			const struct xp_profile *profile, const unsigned char *req)
+{
+	const struct xv_item *item;
+	const char *peer = NULL;
+	int last = 0;
+
+	for (size_t i = 0; i < profile->count; i++)
+		if (!memcmp(profile->nodes[i].pub, s->remote, 32))
+			peer = profile->nodes[i].alias;
+	if (!peer)
+		return send_code(s, DENIED);
+	item = xvs_report_item(ctx, req + 1, req + 17, from_be(req + 33));
+	if (!item || !xfile_path_ok(item->path))
+		return send_code(s, DENIED);
+	if (send_code(s, REPORT_ACCEPT))
+		return 6;
+	show_report(peer, item, 0, "Receiving", 0);
+	for (;;) {
+		unsigned char event;
+		size_t n;
+		const char *result;
+		int64_t now = xp_monotonic_ms();
+
+		if (now < 0)
+			break;
+		s->deadline_ms = now + 120000;
+		if (xp_recv(s, &event, 1, &n) || n != 1)
+			break;
+		result = report_result(event);
+		if (result) {
+			if (event == REPORT_READY || event == REPORT_SEALED) {
+				if (last != 100 && last != -1)
+					break;
+				if (last == -1)
+					result = event == REPORT_READY ?
+						"Confirmed: ready in worktree (cached)" :
+						"Confirmed: encrypted snapshot already cached";
+			} else {
+				/* A verified download can still fail to install. */
+				last = -1;
+			}
+			show_report(peer, item, last, result, 1);
+			return send_code(s, REPORT_ACCEPT);
+		}
+		if (event == REPORT_CACHE && !last) {
+			show_report(peer, item, -1, "Checking cached snapshot", 0);
+			last = -1;
+			continue;
+		}
+		if (!event || event <= last || event > 100)
+			break;
+		if (event == 100)
+			show_report(peer, item, 100, "Awaiting confirmation", 0);
+		else if (isatty(STDERR_FILENO) || event / 10 > last / 10)
+			show_report(peer, item, event, "Receiving", 0);
+		last = event;
+	}
+	show_report(peer, item, last > 0 ? last : -1, "Status connection lost. Result unconfirmed.", 1);
+	return 6;
+}
+#endif
+
 /* The authenticated sender compares the prefix before it accepts a resume.
  * The recipient still verifies the complete object under its content key. */
 static int prefix_hash(int fd, uint64_t count, unsigned char hash[32])
@@ -335,8 +454,8 @@ static int prefix_hash(int fd, uint64_t count, unsigned char hash[32])
 	xf_sha256_final(&h, hash);
 	return 0;
 }
-static int serve_legacy(const struct xv_ctx *ctx, struct xp_session *s, const struct xp_profile *profile,
-			const unsigned char secret[32], const unsigned char *request, int delegated)
+static int serve_legacy(const struct xv_stream *ctx, struct xp_session *s, const struct xp_profile *profile,
+			const struct xp_device_key *secret, const unsigned char *request, int delegated)
 {
 	unsigned char frame[XP_FRAME + 1], prefix[32];
 	struct xv_item cached = { 0 };
@@ -351,9 +470,9 @@ static int serve_legacy(const struct xv_ctx *ctx, struct xp_session *s, const st
 		cached.epoch = epoch;
 		rc = xg_authorize(profile, secret, s->remote, &cached, 1);
 		if (!rc)
-			rc = xv_cached(ctx, cached.owner, cached.share, cached.version, epoch, &fd, NULL);
+			rc = xvs_cached(ctx, cached.owner, cached.share, cached.version, epoch, &fd, NULL);
 	} else
-		rc = xv_export(ctx, s->remote, request + 1, request + 17, epoch, &fd, frame + 1);
+		rc = xvs_export(ctx, s->remote, request + 1, request + 17, epoch, &fd, frame + 1);
 	if (rc)
 		return send_code(s, DENIED);
 	offset = from_be(request + 41);
@@ -368,7 +487,7 @@ static int serve_legacy(const struct xv_ctx *ctx, struct xp_session *s, const st
 		offset = 0;
 	if (lseek(fd, (off_t)offset, SEEK_SET) < 0 ||
 	    (delegated ? xg_may_send(ctx, profile, secret, s->remote, &cached, 0) :
-			 xv_allowed(ctx, s->remote, request + 1, request + 17, epoch))) {
+			 xvs_allowed(ctx, s->remote, request + 1, request + 17, epoch))) {
 		xf_wipe(frame + 1, 32);
 		close(fd);
 		return send_code(s, DENIED);
@@ -380,7 +499,7 @@ static int serve_legacy(const struct xv_ctx *ctx, struct xp_session *s, const st
 	} else {
 		frame[0] = KEY;
 		be64(frame + 33, offset);
-		rc = xv_digest(ctx, s->remote, request + 1, request + 17, epoch, frame + 41);
+		rc = xvs_digest(ctx, s->remote, request + 1, request + 17, epoch, frame + 41);
 		if (!rc)
 			rc = xp_send(s, frame, 73);
 	}
@@ -390,7 +509,7 @@ static int serve_legacy(const struct xv_ctx *ctx, struct xp_session *s, const st
 		/* The open object remains immutable. Permission is live, including
 		 * immediately before issuing the final commit-to-receive message. */
 		if ((delegated ? xg_may_send(ctx, profile, secret, s->remote, &cached, 0) :
-				 xv_allowed(ctx, s->remote, request + 1, request + 17, epoch))) {
+				 xvs_allowed(ctx, s->remote, request + 1, request + 17, epoch))) {
 			rc = send_code(s, DENIED);
 			break;
 		}
@@ -411,8 +530,8 @@ static int serve_legacy(const struct xv_ctx *ctx, struct xp_session *s, const st
 	close(fd);
 	return rc;
 }
-static int serve_request(const struct xv_ctx *ctx, struct xp_session *s, const struct xp_profile *profile,
-			 const unsigned char secret[32], const unsigned char public_key[32])
+static int serve_request(const struct xv_stream *ctx, struct xp_session *s, const struct xp_profile *profile,
+			 const struct xp_device_key *secret, const unsigned char public_key[32])
 {
 	unsigned char request[113];
 	int delegated = 0;
@@ -434,7 +553,11 @@ static int serve_request(const struct xv_ctx *ctx, struct xp_session *s, const s
 		}
 		return rc ? rc : send_code(s, END);
 	}
-	if (ctx->link && request[0] != GET &&
+#ifndef NO_PTHREADS
+	if (!profile->link && xvs_scoped(ctx) && n == 41 && request[0] == REPORT_OPEN)
+		return serve_report(ctx, s, profile, request);
+#endif
+	if (xvs_scoped(ctx) && request[0] != GET &&
 	    !(request[0] == XR_OPEN && n == 73 && !memcmp(request + 41, public_key, 32)))
 		return send_code(s, DENIED);
 	if (request[0] == XR_OPEN)
@@ -495,11 +618,10 @@ static int unix_server_lock(const char *endpoint)
 	return -1;
 }
 struct listener_state {
-	const struct xv_ctx *ctx;
+	const struct xv_stream *ctx;
 	const struct xp_profile *profile;
-	const unsigned char *sk, *pk;
-	const struct xv_item *offers;
-	size_t offer_count;
+	const struct xp_device_key *sk;
+	const unsigned char *pk;
 	int (*allowed)(void *, const unsigned char[32]);
 	void *allow_arg;
 #ifndef NO_PTHREADS
@@ -526,19 +648,17 @@ static void *serve_client(void *opaque)
 	if (p->link) {
 		if (!xn_socket_options(fd) && !xp_link_accept(&s, fd, p->link, server->sk) &&
 		    (!server->allowed || server->allowed(server->allow_arg, s.remote))) {
-			struct xv_link_grant grant = {
-				.peer = s.remote, .offers = server->offers, .count = server->offer_count,
-				.file_recipient = p->link->git_routes && p->link->nr_allowed == 1 ?
-					p->link->allowed[0] : NULL
-			};
-			struct xv_ctx scoped = *server->ctx;
-			scoped.link = &grant;
+			struct xv_stream *scoped = xvs_bind(server->ctx, s.remote);
+
+			if (!scoped)
+				goto done;
 #ifndef NO_PTHREADS
 			pthread_mutex_lock(&server->lock);
 			server->authenticated++;
 			pthread_mutex_unlock(&server->lock);
 #endif
-			serve_request(&scoped, &s, p, server->sk, server->pk);
+			serve_request(scoped, &s, p, server->sk, server->pk);
+			xvs_unbind(scoped);
 #ifndef NO_PTHREADS
 			pthread_mutex_lock(&server->lock);
 			server->authenticated--;
@@ -549,14 +669,20 @@ static void *serve_client(void *opaque)
 	} else if (!xn_socket_options(fd) && (strncmp(p->listen, "unix:", 5) || uid_ok(fd)) &&
 	    !xp_load_profile(&live) && !strcmp(live.root, p->root) &&
 	    !strcmp(live.listen, p->listen) && !memcmp(live.workspace, p->workspace, 16) &&
-	    !xp_handshake(&s, fd, 0, server->sk, NULL, p->workspace)) {
+	    !xp_device_handshake(&s, fd, 0, server->sk, NULL, p->workspace, 0)) {
 		for (size_t i = 0; i < live.count; i++) {
 			if (!memcmp(s.remote, live.nodes[i].pub, 32)) {
-				serve_request(server->ctx, &s, &live, server->sk, server->pk);
+				struct xv_stream *scoped = xvs_bind(server->ctx, s.remote);
+
+				if (scoped) {
+					serve_request(scoped, &s, &live, server->sk, server->pk);
+					xvs_unbind(scoped);
+				}
 				break;
 			}
 		}
 	}
+done:
 	xf_wipe(&s, sizeof(s));
 #ifndef NO_PTHREADS
 	pthread_mutex_lock(&server->lock);
@@ -617,22 +743,24 @@ static void dispatch(struct listener_state *state, int fd)
 #endif
 }
 
-int xp_serve(const struct xv_ctx *ctx, int prebound)
+int xp_serve(const struct xv_stream *ctx, int prebound)
 {
 	struct xp_profile p;
-	unsigned char sk[32], pk[32];
+	struct xp_device_key *sk;
+	unsigned char pk[32];
 	struct listener_state state = {
-		.ctx = ctx, .profile = &p, .sk = sk, .pk = pk,
+		.ctx = ctx, .profile = &p, .pk = pk,
 	};
 	int listening = -1, lan_fd = -1, unix_lock = -1, relay, rc = xp_load_profile(&p);
-	if (rc || !ctx || strcmp(p.root, ctx->root))
+	if (rc || !ctx || !xvs_matches_root(ctx, p.root))
 		return 4;
-	if (xp_load_secret(sk))
+	if (xp_device_open(&sk))
 		return 4;
-	xf_public(pk, sk);
+	state.sk = sk;
+	xp_device_public(pk, sk);
 	relay = !strncmp(p.listen, "relay:", 6);
 	if (!strncmp(p.listen, "unix:", 5) && (unix_lock = unix_server_lock(p.listen)) < 0) {
-		xf_wipe(sk, 32);
+		xp_device_close(sk);
 		return 5;
 	}
 	if (!relay)
@@ -640,7 +768,7 @@ int xp_serve(const struct xv_ctx *ctx, int prebound)
 	if (!relay && listening < 0) {
 		if (unix_lock >= 0)
 			close(unix_lock);
-		xf_wipe(sk, 32);
+		xp_device_close(sk);
 		return 5;
 	}
 	if (p.discovery[0] && !relay && (lan_fd = xp_lan_open(&p)) < 0) {
@@ -648,7 +776,7 @@ int xp_serve(const struct xv_ctx *ctx, int prebound)
 			close(listening);
 		if (unix_lock >= 0)
 			close(unix_lock);
-		xf_wipe(sk, 32);
+		xp_device_close(sk);
 		return 5;
 	}
 #ifndef NO_PTHREADS
@@ -688,7 +816,7 @@ int xp_serve(const struct xv_ctx *ctx, int prebound)
 		unlink(p.listen + 5);
 		close(unix_lock);
 	}
-	xf_wipe(sk, 32);
+	xp_device_close(sk);
 	return rc;
 }
 #ifndef NO_PTHREADS
@@ -711,26 +839,28 @@ static void *accept_direct(void *data)
 }
 #endif
 
-int xp_link_serve(const struct xv_ctx *ctx, const struct xh_config *cfg, const char *name,
+int xp_link_serve(const struct xv_stream *ctx, const struct xh_config *cfg, const char *name,
 		  const struct xv_item *offers, size_t count)
 {
 	struct xp_profile p = { .link = cfg };
-	unsigned char sk[32], pk[32];
+	struct xp_device_key *sk;
+	unsigned char pk[32];
 	uint16_t port = 0;
 	struct listener_state server = {
-		.ctx = ctx, .profile = &p, .sk = sk, .pk = pk, .offers = offers, .offer_count = count,
+		.ctx = ctx, .profile = &p, .pk = pk,
 	};
 #ifndef NO_PTHREADS
 	struct direct_listener listener = { .server = &server, .fd = -1 };
 	pthread_t direct;
 #endif
-	if (count > XV_PAIR_MAX || (count && !offers) || xp_load_secret(sk))
+	if (count > XV_PAIR_MAX || (count && !offers) || xp_device_open(&sk))
 		return 4;
 	memcpy(p.workspace, cfg->workspace, sizeof(p.workspace));
-	xf_public(pk, sk);
+	server.sk = sk;
+	xp_device_public(pk, sk);
 #ifndef NO_PTHREADS
 	if (init_listener_threads(&server)) {
-		xf_wipe(sk, sizeof(sk));
+		xp_device_close(sk);
 		return 7;
 	}
 	if (!cfg->relay_only)
@@ -757,34 +887,30 @@ static int reverse_recipient(void *arg, const unsigned char peer[32])
 	return !memcmp(arg, peer, 32);
 }
 
-static int git_serve(const struct xv_ctx *ctx, const struct xh_config *cfg,
+static int git_serve(const struct xv_stream *ctx, const struct xh_config *cfg,
 		     const struct xv_item *offers, size_t count, int listener,
 		     int (*allowed)(void *, const unsigned char[32]), void *allow_arg,
 		     const struct xg_route *route, const unsigned char challenge[16],
-		     uint64_t until, const unsigned char secret[32], int ready_fd, int background)
+		     uint64_t until, const struct xp_device_key *secret, int ready_fd, int background)
 {
-	unsigned char sk[32], pk[32];
+	unsigned char pk[32];
 	struct xp_profile p = { .link = cfg };
 	struct listener_state state = {
-		.ctx = ctx, .profile = &p, .sk = sk, .pk = pk, .offers = offers,
-		.offer_count = count, .allowed = allowed, .allow_arg = allow_arg,
+		.ctx = ctx, .profile = &p, .sk = secret, .pk = pk,
+		.allowed = allowed, .allow_arg = allow_arg,
 	};
 	int prefer_wan = 0, claimed = 0, rc = 0;
 	if (!cfg->git_routes || (count && !offers) || count > XV_PAIR_MAX || !secret) {
 		fputs("xfile: invalid XFile data worker configuration\n", stderr);
 		return 4;
 	}
-	/* These workers run after fork. In particular, calling the macOS
-	 * Keychain here can abort before the first connection is accepted. */
-	memcpy(sk, secret, sizeof(sk));
 	memcpy(p.workspace, cfg->workspace, sizeof(p.workspace));
-	xf_public(pk, sk);
+	xp_device_public(pk, secret);
 #ifndef NO_PTHREADS
 	if (init_listener_threads(&state)) {
 		fputs("xfile: cannot initialize XFile data worker synchronization\n", stderr);
 		if (ready_fd >= 0)
 			close(ready_fd);
-		xf_wipe(sk, sizeof(sk));
 		return 7;
 	}
 #endif
@@ -907,23 +1033,22 @@ static int git_serve(const struct xv_ctx *ctx, const struct xh_config *cfg,
 	pthread_cond_destroy(&state.idle);
 	pthread_mutex_destroy(&state.lock);
 #endif
-	xf_wipe(sk, sizeof(sk));
 	return rc;
 }
 
-int xn_serve(const struct xv_ctx *ctx, const struct xh_config *cfg,
+int xn_serve(const struct xv_stream *ctx, const struct xh_config *cfg,
 	     const struct xv_item *offers, size_t count, int listener,
-	     const unsigned char secret[32], int ready_fd, int background,
+	     const struct xp_device_key *secret, int ready_fd, int background,
 	     int (*allowed)(void *, const unsigned char[32]), void *arg)
 {
 	return git_serve(ctx, cfg, offers, count, listener, allowed, arg, NULL, NULL, 0,
 			 secret, ready_fd, background);
 }
 
-int xn_reverse_serve(const struct xv_ctx *ctx, const struct xh_config *cfg,
+int xn_reverse_serve(const struct xv_stream *ctx, const struct xh_config *cfg,
 		     const struct xv_item *offers, size_t count, const struct xg_route *route,
 		     const unsigned char recipient[32], const unsigned char challenge[16],
-		     uint64_t until, const unsigned char secret[32])
+		     uint64_t until, const struct xp_device_key *secret)
 {
 	unsigned char peer[32];
 	memcpy(peer, recipient, sizeof(peer));
@@ -931,22 +1056,8 @@ int xn_reverse_serve(const struct xv_ctx *ctx, const struct xh_config *cfg,
 			 route, challenge, until, secret, -1, 0);
 }
 
-int xp_service(const struct xv_ctx *ctx, int argc, const char **argv)
-{
-	if (argc == 2 && !strcmp(argv[0], "keychain") && !strcmp(argv[1], "import"))
-		return xp_keychain_import();
-	if (argc == 2 && !strcmp(argv[0], "identity") &&
-	    (!strcmp(argv[1], "show") || !strcmp(argv[1], "init")))
-		return xp_ident(!strcmp(argv[1], "init"));
-	if (argc == 4 && !strcmp(argv[0], "config") &&
-	    (!strcmp(argv[1], "check") || !strcmp(argv[1], "import")) && !strcmp(argv[2], "--file"))
-		return xp_config(argv[3], !strcmp(argv[1], "import"));
-	if (argc == 2 && !strcmp(argv[0], "run") && !strcmp(argv[1], "--role=peer"))
-		return xp_serve(ctx, -1);
-	return 2;
-}
 int xp_connect_session(struct xp_session *s, const struct xp_profile *p,
-		       const struct xp_node *node, const unsigned char sk[32])
+		       const struct xp_node *node, const struct xp_device_key *sk)
 {
 	unsigned long long start = xr_clock_ms();
 	unsigned attempt = 0;
@@ -954,6 +1065,8 @@ int xp_connect_session(struct xp_session *s, const struct xp_profile *p,
 	int fd, rc;
 	if (p->link)
 		return xp_link_connect(s, p, node, sk, NULL);
+	if (p->turn && !strncmp(node->endpoint, "tcp:", 4))
+		return xt_session(s, p, node, sk);
 	/* A failed authenticated relay-admission or Noise handshake is final.
 	 * Only retry transient dial failures on the already selected endpoint. */
 	do {
@@ -963,7 +1076,7 @@ int xp_connect_session(struct xp_session *s, const struct xp_profile *p,
 		if (relay || !xr_retry_dial(errno, attempt++, start))
 			return 5;
 	} while (1);
-	rc = xp_handshake(s, fd, 1, sk, node->pub, p->workspace);
+	rc = xp_device_handshake(s, fd, 1, sk, node->pub, p->workspace, 0);
 	if (rc)
 		close(fd);
 	return rc;
@@ -971,6 +1084,7 @@ int xp_connect_session(struct xp_session *s, const struct xp_profile *p,
 void xp_disconnect(struct xp_session *s)
 {
 	close(s->fd);
+	xt_release(s->lease);
 	xf_wipe(s, sizeof(*s));
 }
 static int collect(struct offers *set, unsigned char *msg, size_t n, struct xp_node *node)
@@ -984,7 +1098,7 @@ static int collect(struct offers *set, unsigned char *msg, size_t n, struct xp_n
 		return 6;
 	memcpy(path, msg + OFFER_HEADER, len);
 	path[len] = 0;
-	if (!xv_path_ok(path))
+	if (!xfile_path_ok(path))
 		return 6;
 	if (set->n == set->cap) {
 		size_t cap = set->cap ? set->cap * 2 : 16;
@@ -1011,7 +1125,7 @@ static int collect(struct offers *set, unsigned char *msg, size_t n, struct xp_n
 	return 0;
 }
 static int query_list_mode(int modern, int *legacy, struct offers *set, const struct xp_profile *p, struct xp_node *node,
-		      const unsigned char sk[32])
+		      const struct xp_device_key *sk)
 {
 	struct xp_session s;
 	unsigned char msg[OFFER_HEADER + XV_PATH];
@@ -1065,7 +1179,7 @@ static int query_list_mode(int modern, int *legacy, struct offers *set, const st
 	return rc;
 }
 static int query_list(struct offers *set, const struct xp_profile *p, struct xp_node *node,
-		      const unsigned char sk[32])
+		      const struct xp_device_key *sk)
 {
 	int legacy = 0, rc = query_list_mode(1, &legacy, set, p, node, sk);
 	if (rc && legacy)
@@ -1101,98 +1215,12 @@ static void json_string(const char *s)
 	}
 	putchar('"');
 }
-struct partial {
-	int dir, fd;
-	char name[88];
-};
-static int private_dir(int fd)
-{
-	struct stat sb;
-	return fd >= 0 && !fstat(fd, &sb) && S_ISDIR(sb.st_mode) &&
-	       sb.st_uid == geteuid() && !(sb.st_mode & 077);
-}
-static int clean_old_parts(int dirfd, int discard_all)
-{
-	DIR *dir;
-	struct dirent *e;
-	time_t now = time(NULL);
-	int dupfd = dup(dirfd), rc = 0;
-	if (dupfd < 0)
-		return 7;
-	dir = fdopendir(dupfd);
-	if (!dir) {
-		close(dupfd);
-		return 7;
-	}
-	while ((e = readdir(dir)) != NULL) {
-		char exp[17], *end;
-		struct stat sb, active;
-		uint64_t expiry;
-		int fd;
-		if (strlen(e->d_name) != 86 || e->d_name[16] != '-' || (strcmp(e->d_name + 81, ".part") && strcmp(e->d_name + 81, ".bits")))
-			continue;
-		memcpy(exp, e->d_name, 16);
-		exp[16] = 0;
-		errno = 0;
-		expiry = strtoull(exp, &end, 16);
-		if (errno || *end || now < 0)
-			continue;
-		if (fstatat(dirfd, e->d_name, &sb, AT_SYMLINK_NOFOLLOW) || !S_ISREG(sb.st_mode))
-			continue;
-		if (!discard_all && (!expiry || expiry > (uint64_t)now) && sb.st_mtime > now - 86400)
-			continue;
-		fd = openat(dirfd, e->d_name, O_RDWR | O_NOFOLLOW | O_CLOEXEC | O_NONBLOCK);
-		if (fd >= 0) {
-			if (!flock(fd, LOCK_EX | LOCK_NB) && !fstat(fd, &active) &&
-			    active.st_dev == sb.st_dev && active.st_ino == sb.st_ino &&
-			    active.st_mtime == sb.st_mtime && unlinkat(dirfd, e->d_name, 0) && errno != ENOENT)
-				rc = 7;
-			close(fd);
-		}
-	}
-	closedir(dir);
-	return rc || fsync(dirfd) ? 7 : 0;
-}
-int xp_gc_parts(const struct xv_ctx *ctx, int discard_all)
+static int partial_open(struct xv_partial *part, const struct xv_stream *ctx,
+			const struct xp_profile *p, const struct offer *o,
+			const unsigned char recipient[32], int sealed)
 {
-	int root = open(ctx->store, O_DIRECTORY | O_RDONLY | O_NOFOLLOW | O_CLOEXEC);
-	int dir, rc;
-	if (!private_dir(root)) {
-		if (root >= 0) close(root);
-		return 7;
-	}
-	dir = openat(root, "parts", O_DIRECTORY | O_RDONLY | O_NOFOLLOW | O_CLOEXEC);
-	rc = dir < 0 ? (errno == ENOENT ? 0 : 7) : 0;
-	close(root);
-	if (dir >= 0) {
-		rc = private_dir(dir) ? clean_old_parts(dir, discard_all) : 7;
-		close(dir);
-	}
-	return rc;
-}
-static int partial_open(struct partial *part, const struct xv_ctx *ctx, const struct xp_profile *p,
-			const struct offer *o, const unsigned char recipient[32], int sealed)
-{
-	unsigned char marker[16 + 32 + 32 + 16 + 16 + 8 + 1 + 32], digest[32];
-	char hex[65];
-	struct stat sb, named;
-	int root;
-	part->fd = part->dir = -1;
-	root = open(ctx->store, O_RDONLY | O_DIRECTORY | O_NOFOLLOW | O_CLOEXEC);
-	if (!private_dir(root)) {
-		if (root >= 0)
-			close(root);
-		return 7;
-	}
-	if (mkdirat(root, "parts", 0700) && errno != EEXIST) {
-		close(root);
-		return 7;
-	}
-	part->dir = openat(root, "parts", O_RDONLY | O_DIRECTORY | O_NOFOLLOW | O_CLOEXEC);
-	close(root);
-	if (!private_dir(part->dir))
-		return 7;
-	(void)clean_old_parts(part->dir, 0);
+	unsigned char marker[XV_PART_MARKER];
+
 	memcpy(marker, p->workspace, 16);
 	memcpy(marker + 16, o->node->pub, 32);
 	memcpy(marker + 48, recipient, 32);
@@ -1201,30 +1229,9 @@ static int partial_open(struct partial *part, const struct xv_ctx *ctx, const st
 	be64(marker + 112, o->epoch);
 	marker[120] = (unsigned char)sealed;
 	memcpy(marker + 121, o->owner, 32);
-	xf_hmac(ctx->wrap, 32, marker, sizeof(marker), digest);
-	xp_hex(digest, 32, hex);
-	snprintf(part->name, sizeof(part->name), "%016" PRIx64 "-%s.part", o->expires, hex);
-	part->fd = openat(part->dir, part->name, O_CREAT | O_RDWR | O_NOFOLLOW | O_CLOEXEC | O_NONBLOCK, 0600);
-	if (part->fd < 0 || fstat(part->fd, &sb) || !S_ISREG(sb.st_mode) || sb.st_nlink != 1 ||
-	    sb.st_uid != geteuid() || (sb.st_mode & 077))
-		return 7;
-	if (flock(part->fd, LOCK_EX | LOCK_NB))
-		return 3;
-	if (fstatat(part->dir, part->name, &named, AT_SYMLINK_NOFOLLOW) ||
-	    named.st_ino != sb.st_ino || named.st_dev != sb.st_dev)
-		return 3;
-	return 0;
-}
-static void partial_close(struct partial *p, int discard)
-{
-	if (p->fd >= 0) {
-		if (discard)
-			unlinkat(p->dir, p->name, 0);
-		close(p->fd);
-	}
-	if (p->dir >= 0)
-		close(p->dir);
+	return xvs_part_open(part, ctx, marker, o->expires);
 }
+
 static int write_fd(int fd, const unsigned char *p, size_t n)
 {
 	while (n) {
@@ -1238,20 +1245,157 @@ static int write_fd(int fd, const unsigned char *p, size_t n)
 	}
 	return 0;
 }
-static int get_offer(const struct xv_ctx *ctx, const struct xp_profile *p, const struct offer *o,
-		     const unsigned char sk[32], int sealed, xv_guard guard, void *arg)
+struct download {
+	struct progress_report *report;
+	const struct xv_stream *vault;
+	const struct xp_profile *profile;
+	const struct xp_node *source;
+	const struct xp_device_key *secret;
+	struct xv_item *item;
+	unsigned char *key;
+	int fd;
+};
+
+struct progress_report {
+	struct xp_session session;
+	int active, last;
+	int64_t updated;
+};
+
+static void start_report(struct progress_report *report, const struct xp_profile *p,
+			 const struct offer *o, const struct xp_device_key *sk)
+{
+	struct xp_session *s = &report->session;
+	unsigned char req[41] = { REPORT_OPEN }, reply;
+	size_t n;
+
+	/* Direct connections only. Old publishers may reject this independent
+	 * request. Neither denial nor a lost report changes the fetch result. */
+	if (!o->ranges || p->link || p->turn || strncmp(o->node->endpoint, "tcp:", 4) ||
+	    memcmp(o->owner, o->node->pub, 32) || xp_connect_session(s, p, o->node, sk))
+		return;
+	memcpy(req + 1, o->share, 16);
+	memcpy(req + 17, o->version, 16);
+	be64(req + 33, o->epoch);
+	s->deadline_ms = xp_monotonic_ms() + 1500;
+	if (xp_send(s, req, sizeof(req)) || xp_recv(s, &reply, 1, &n) ||
+	    n != 1 || reply != REPORT_ACCEPT) {
+		xp_disconnect(s);
+		return;
+	}
+	report->active = 1;
+}
+
+static void report_event(struct progress_report *report, unsigned char event)
+{
+	if (!report->active)
+		return;
+	report->session.deadline_ms = xp_monotonic_ms() + 250;
+	if (send_code(&report->session, event)) {
+		xp_disconnect(&report->session);
+		report->active = 0;
+	}
+}
+
+static void download_progress(void *data, uint64_t done, uint64_t total)
+{
+	struct download *d = data;
+	struct progress_report *report = d->report;
+	int percent = (int)(done * 100 / total);
+	int64_t now = xp_monotonic_ms();
+
+	if (!report->active || percent <= report->last ||
+	    (percent < 100 && now - report->updated < 200))
+		return;
+	report->last = percent;
+	report->updated = now;
+	report_event(report, (unsigned char)percent);
+}
+
+static void finish_report(struct progress_report *report, int rc, int sealed)
+{
+	unsigned char result;
+
+	switch (rc) {
+	case 0: result = sealed ? REPORT_SEALED : REPORT_READY; break;
+	case 3: result = REPORT_CONFLICT; break;
+	case 5: result = REPORT_UNAVAILABLE; break;
+	case 6: result = REPORT_INVALID; break;
+	case 7: result = REPORT_IO; break;
+	default: result = REPORT_FAILED; break;
+	}
+	report_event(report, result);
+	if (report->active) {
+		unsigned char ack;
+		size_t n;
+
+		/* Order adjacent directory summaries without making the local
+		 * commit depend on delivery of the receipt. */
+		(void)xp_recv(&report->session, &ack, 1, &n);
+		xp_disconnect(&report->session);
+	}
+}
+
+static int connect_download(void *data, struct xp_session *s)
+{
+	struct download *d = data;
+
+	return xp_connect_session(s, d->profile, d->source, d->secret);
+}
+
+static int bind_metadata(void *data, const unsigned char *metadata, int first)
+{
+	struct download *d = data;
+
+	if (!first)
+		return memcmp(d->key, metadata, 32) ||
+			memcmp(d->item->digest, metadata + 32, 32);
+	memcpy(d->key, metadata, 32);
+	memcpy(d->item->digest, metadata + 32, 32);
+	return 0;
+}
+
+static int download_cached(void *data)
+{
+	struct download *d = data;
+	const struct xv_item *item = d->item;
+	int fd;
+
+	if (xvs_cached(d->vault, item->owner, item->share, item->version,
+		      item->epoch, &fd, NULL))
+		return 0;
+	close(fd);
+	return 1;
+}
+
+static int apply_download(void *data, int from_cache)
+{
+	struct download *d = data;
+
+	if (from_cache) {
+		report_event(d->report, REPORT_CACHE);
+		return xvs_apply_cached(d->vault, d->item);
+	}
+	return xvs_receive(d->vault, d->item->owner, d->item, d->key, d->fd);
+}
+
+static int get_offer(const struct xv_stream *ctx, const struct xp_profile *p, const struct offer *o,
+		     const struct xp_device_key *sk, int sealed)
 {
 	struct xp_session s;
 	unsigned char request[113] = { GET }, frame[XP_FRAME + 1], key[32], recipient[32];
 	size_t n;
 	uint64_t total = 0, accepted;
 	struct xv_item item = { 0 };
-	struct partial tmp = { -1, -1, { 0 } };
+	struct xv_partial tmp = { .fd = -1, .dir = -1 };
 	struct stat sb;
 	int delegated = memcmp(o->owner, o->node->pub, 32) != 0;
 	int rc, discard = 0, slot = -1;
-	if (!sealed && (rc = xv_can_apply(ctx, o->path)))
-		return rc;
+	struct progress_report report = { 0 };
+
+	start_report(&report, p, o, sk);
+	if (!sealed && (rc = xvs_can_apply(ctx, o->path)))
+		goto close_part;
 	memcpy(item.path, o->path, strlen(o->path) + 1);
 	item.kind = o->kind;
 	memcpy(item.share, o->share, 16);
@@ -1267,15 +1411,24 @@ static int get_offer(const struct xv_ctx *ctx, const struct xp_profile *p, const
 		request[0] = XG_DEPUTY_GET;
 		memcpy(request + 81, o->owner, 32);
 	}
-	xf_public(recipient, sk);
+	xp_device_public(recipient, sk);
 	rc = partial_open(&tmp, ctx, p, o, recipient, sealed);
 	if (rc)
 		goto close_part;
 	if (o->ranges) {
+		struct download d = {
+			.vault = ctx, .profile = p, .source = o->node,
+			.secret = sk, .item = &item, .key = key,
+			.fd = tmp.fd, .report = &report,
+		};
 		struct xr_receive r = {
-			.vault = ctx, .profile = p, .source = o->node, .secret = sk, .item = &item, .key = key,
+			.context = &d, .connect = connect_download,
+			.metadata = bind_metadata, .cached = download_cached,
+			.apply = apply_download, .map_key = tmp.map_key,
+			.progress = report.active ? download_progress : NULL,
+			.deputy = delegated, .endpoint = o->node->endpoint, .item = &item,
 			.partdir = tmp.dir, .datafd = tmp.fd, .partname = tmp.name,
-			.sealed = sealed, .max_lanes = (unsigned)o->ranges, .guard = guard, .guard_arg = arg
+			.max_lanes = (unsigned)o->ranges,
 		};
 		rc = xp_range_fetch(&r, &discard);
 		goto close_part;
@@ -1371,13 +1524,14 @@ static int get_offer(const struct xv_ctx *ctx, const struct xp_profile *p, const
 		rc = 7;
 		goto out;
 	}
-	rc = xv_receive(ctx, o->owner, &item, key, tmp.fd, sealed, guard, arg);
+	rc = xvs_receive(ctx, o->owner, &item, key, tmp.fd);
 	discard = !rc || rc == 5 || rc == 6;
 out:
 	xp_disconnect(&s);
 close_part:
 	if (slot >= 0) xr_stream_release(slot);
-	partial_close(&tmp, discard);
+	xv_part_close(&tmp, discard);
+	finish_report(&report, rc, sealed);
 	xf_wipe(key, 32);
 	xf_wipe(frame, sizeof(frame));
 	return rc;
@@ -1479,11 +1633,10 @@ static int path_order(const void *a, const void *b)
 	return strcmp((*left)->path, (*right)->path);
 }
 
-static int pick_directories(const struct xv_ctx *ctx, const struct xp_profile *p,
-			    struct offers *set, const unsigned char sk[32], int sealed,
-			    xv_guard guard, void *arg)
+static int pick_items(const struct xv_stream *ctx, const struct xp_profile *p,
+		      struct offers *set, const struct xp_device_key *sk, int sealed)
 {
-	struct offer **dirs = NULL;
+	struct offer **items = NULL;
 	size_t hosts[XP_MAX_PEERS], counts[XP_MAX_PEERS] = { 0 };
 	size_t n = 0, host_count = 0, first = 0, limit, selected_host = 0;
 	char line[32];
@@ -1491,22 +1644,21 @@ static int pick_directories(const struct xv_ctx *ctx, const struct xp_profile *p
 	int rc = 0;
 
 	for (size_t i = 0; i < set->n; i++)
-		if (set->v[i].kind == 'd')
-			counts[set->v[i].node - p->nodes]++;
+		counts[set->v[i].node - p->nodes]++;
 	for (size_t i = 0; i < p->count; i++)
 		if (counts[i])
 			hosts[host_count++] = i;
 	if (!host_count) {
-		fputs("xfile: no authorized directories available\n", stderr);
+		fputs("xfile: no authorized items available\n", stderr);
 		return 5;
 	}
 	if (host_count > 1) {
-		fputs("XFile sources with authorized directories:\n", stderr);
+		fputs("XFile sources with authorized items:\n", stderr);
 		for (size_t i = 0; i < host_count; i++) {
 			const struct xp_node *node = p->nodes + hosts[i];
 			char hex[65];
 			xp_hex(node->pub, 32, hex);
-			fprintf(stderr, "%zu  %s  %s  (%zu directories)\n",
+			fprintf(stderr, "%zu  %s  %s  (%zu items)\n",
 				i + 1, node->alias, hex, counts[hosts[i]]);
 		}
 		fputs("Select source number (Enter to cancel): ", stderr);
@@ -1517,27 +1669,39 @@ static int pick_directories(const struct xv_ctx *ctx, const struct xp_profile *p
 			return 8;
 	}
 	selected_host = hosts[selected_host];
-	dirs = calloc(counts[selected_host], sizeof(*dirs));
-	if (!dirs)
+	items = calloc(counts[selected_host], sizeof(*items));
+	if (!items)
 		return 7;
 	for (size_t i = 0; i < set->n; i++)
-		if (set->v[i].node == p->nodes + selected_host && set->v[i].kind == 'd')
-			dirs[n++] = set->v + i;
-	QSORT(dirs, n, path_order);
-	fprintf(stderr, "Directories from %s:\n", p->nodes[selected_host].alias);
+		if (set->v[i].node == p->nodes + selected_host)
+			items[n++] = set->v + i;
+	QSORT(items, n, path_order);
+	fprintf(stderr, "Items from %s:\n", p->nodes[selected_host].alias);
 	for (size_t i = 0; i < n; i++) {
-		fprintf(stderr, "%zu  ", i + 1);
-		menu_text(dirs[i]->path);
-		fprintf(stderr, "  (%" PRIu64 " bytes)\n", dirs[i]->bytes);
+		fprintf(stderr, "%zu  %s  ", i + 1,
+			items[i]->kind == 'f' ? "file" : "directory");
+		menu_text(items[i]->path);
+		fprintf(stderr, "  (%" PRIu64 " bytes)\n", items[i]->bytes);
 	}
-	fputs("Select directory number or 'all' (Enter to cancel): ", stderr);
+	fputs("Select item number or 'all' for directories (Enter to cancel): ", stderr);
 	rc = menu_line(line, sizeof(line));
 	if (rc <= 0) {
 		rc = rc < 0 ? 8 : 0;
 		goto out;
 	}
-	limit = n;
-	if (strcmp(line, "all")) {
+	if (!strcmp(line, "all")) {
+		/* Keep the historical directory-only scope of "all". */
+		limit = 0;
+		for (size_t i = 0; i < n; i++)
+			if (items[i]->kind == 'd')
+				items[limit++] = items[i];
+		if (!limit) {
+			fputs("xfile: select a file by number\n", stderr);
+			rc = 8;
+			goto out;
+		}
+		n = limit;
+	} else {
 		if (menu_number(line, n, &first)) {
 			rc = 8;
 			goto out;
@@ -1545,31 +1709,35 @@ static int pick_directories(const struct xv_ctx *ctx, const struct xp_profile *p
 		limit = first + 1;
 	}
 	for (size_t i = first; i < limit; i++) {
-		if ((i && !strcmp(dirs[i - 1]->path, dirs[i]->path)) ||
-		    (i + 1 < n && !strcmp(dirs[i + 1]->path, dirs[i]->path))) {
+		if ((i && !strcmp(items[i - 1]->path, items[i]->path)) ||
+		    (i + 1 < n && !strcmp(items[i + 1]->path, items[i]->path))) {
 			rc = 8;
 			goto out;
 		}
-		total += dirs[i]->bytes;
+		if (items[i]->bytes > UINT64_MAX - total) {
+			rc = 8;
+			goto out;
+		}
+		total += items[i]->bytes;
 	}
-	fprintf(stderr, "Receive %zu director%s (%" PRIu64 " bytes) from %s? [y/N] ",
-		limit - first, limit - first == 1 ? "y" : "ies", total, p->nodes[selected_host].alias);
+	fprintf(stderr, "Receive %zu item%s (%" PRIu64 " bytes) from %s? [y/N] ",
+		limit - first, limit - first == 1 ? "" : "s", total, p->nodes[selected_host].alias);
 	rc = menu_line(line, sizeof(line));
 	if (rc != 1 || (strcmp(line, "y") && strcmp(line, "yes"))) {
 		rc = rc < 0 ? 8 : 0;
 		goto out;
 	}
 	for (size_t i = first; i < limit; i++) {
-		rc = get_offer(ctx, p, dirs[i], sk, sealed, guard, arg);
+		rc = get_offer(ctx, p, items[i], sk, sealed);
 		if (rc) {
-			fprintf(stderr, "xfile: stopped after %zu/%zu directories at ", i - first, limit - first);
-			menu_text(dirs[i]->path);
+			fprintf(stderr, "xfile: stopped after %zu/%zu items at ", i - first, limit - first);
+			menu_text(items[i]->path);
 			fputc('\n', stderr);
 			break;
 		}
 	}
 out:
-	free(dirs);
+	free(items);
 	return rc;
 }
 struct forgotten_id {
@@ -1667,24 +1835,27 @@ static int check_sub(const struct xv_item *item, void *opaque)
 	k->missing = 1;
 	return 0;
 }
-static int fetch(const struct xv_ctx *ctx, const char *host, const char *dir, const char *file,
-		 int list_only, int json, int sealed, int interactive, xv_guard guard, void *arg)
+static int fetch(const struct xv_stream *ctx, const char *host, const char *dir, const char *file,
+		 int list_only, int json, int sealed, int interactive, const char *turn)
 {
 	struct xp_profile p;
 	struct offers set = { 0 };
 	unsigned char status[XP_MAX_PEERS] = { 0 };
 	struct known_state known = { .set = &set, .profile = &p, .status = status, .dir = dir, .file = file };
-	unsigned char sk[32] = { 0 };
+	struct xp_device_key *sk;
 	unsigned counts[XP_MAX_PEERS] = { 0 };
 	size_t matches_count = 0;
 	int rc = xp_load_profile(&p), network_error = 0, attempted = 0, source = -1, exact = 0;
-	if (rc || !ctx || strcmp(ctx->root, p.root))
+	if (rc || !ctx || !xvs_matches_root(ctx, p.root))
 		return 4;
-	if ((dir && file) || (dir && !xv_path_ok(dir)) || (file && !xv_path_ok(file)))
+	if ((dir && file) || (dir && !xfile_path_ok(dir)) || (file && !xfile_path_ok(file)))
 		return 2;
-	if (xp_load_secret(sk))
+	if (xp_device_open(&sk))
 		return 4;
-	xp_lan_resolve(&p, sk);
+	if (strcmp(turn, "off"))
+		p.turn = turn;
+	else
+		xp_lan_resolve(&p, sk);
 	if (host) {
 		unsigned candidates = 0;
 		for (size_t i = 0; i < p.count; i++)
@@ -1718,15 +1889,14 @@ static int fetch(const struct xv_ctx *ctx, const char *host, const char *dir, co
 				goto out;
 		}
 	}
-	rc = 0;
 	if (host && !attempted) {
 		rc = 5;
 		goto out;
 	}
-	rc = xv_list(ctx, NULL, check_sub, &known);
+	rc = xvs_list(ctx, NULL, check_sub, &known);
 	for (size_t i = 0; !rc && i < known.n; i++) {
 		struct forgotten_id *id = known.forget + i;
-		rc = xv_forget(ctx, id->owner, id->share, id->version, id->epoch);
+		rc = xvs_forget(ctx, id->owner, id->share, id->version, id->epoch);
 	}
 	if (rc)
 		goto out;
@@ -1754,7 +1924,7 @@ static int fetch(const struct xv_ctx *ctx, const char *host, const char *dir, co
 	}
 	if (interactive) {
 		rc = !set.n && network_error ? network_error :
-			pick_directories(ctx, &p, &set, sk, sealed, guard, arg);
+			pick_items(ctx, &p, &set, sk, sealed);
 		goto out;
 	}
 	if (!host && !dir && !file && known.missing) {
@@ -1776,7 +1946,7 @@ static int fetch(const struct xv_ctx *ctx, const char *host, const char *dir, co
 			if (known.local_count != 1)
 				rc = 8;
 			else {
-				rc = xv_restore_mode(ctx, &known.local, sealed, guard, arg);
+				rc = xvs_restore_mode(ctx, &known.local);
 				if (!rc)
 					fputs("xfile: used the previously authorized local cache (owner offline)\n", stderr);
 			}
@@ -1792,7 +1962,7 @@ static int fetch(const struct xv_ctx *ctx, const char *host, const char *dir, co
 	for (size_t j = 0; j < set.n; j++) {
 		struct offer *o = set.v + j;
 		if (o->node == p.nodes + source && matches(o, dir, file) && (!exact || !strcmp(o->path, dir))) {
-			rc = get_offer(ctx, &p, o, sk, sealed, guard, arg);
+			rc = get_offer(ctx, &p, o, sk, sealed);
 			if (rc)
 				goto out;
 		}
@@ -1802,22 +1972,21 @@ static int fetch(const struct xv_ctx *ctx, const char *host, const char *dir, co
 		free(set.v[i].path);
 	free(known.forget);
 	free(set.v);
-	xf_wipe(sk, 32);
+	xp_device_close(sk);
 	return rc;
 }
 
-int xp_fetch(const struct xv_ctx *ctx, const char *host, const char *dir, const char *file,
-	     int list_only, int json, int sealed, xv_guard guard, void *arg)
+int xp_fetch(const struct xv_stream *ctx, const char *host, const char *dir, const char *file,
+	     int list_only, int json, int sealed, const char *turn)
 {
-	return fetch(ctx, host, dir, file, list_only, json, sealed, 0, guard, arg);
+	return fetch(ctx, host, dir, file, list_only, json, sealed, 0, turn);
 }
 
-int xp_pick_fetch(const struct xv_ctx *ctx, const char *host, int sealed,
-		  xv_guard guard, void *arg)
+int xp_pick_fetch(const struct xv_stream *ctx, const char *host, int sealed, const char *turn)
 {
 	if (!isatty(STDIN_FILENO) || !isatty(STDERR_FILENO))
 		return 8;
-	return fetch(ctx, host, NULL, NULL, 0, 0, sealed, 1, guard, arg);
+	return fetch(ctx, host, NULL, NULL, 0, 0, sealed, 1, turn);
 }
 
 /* Sort on the same component comparison the vault uses for portability.
@@ -1939,13 +2108,13 @@ static int link_select(struct xp_profile *p, const struct offers *offers, const
 	return rc;
 }
 
-static int fetch_link_selection(const struct xv_ctx *ctx, struct xp_profile *profile,
-				const struct link_selection *picked, const unsigned char sk[32],
-				int sealed, xv_guard guard, void *arg)
+static int fetch_link_selection(const struct xv_stream *ctx, struct xp_profile *profile,
+				const struct link_selection *picked, const struct xp_device_key *sk,
+				int sealed)
 {
 	for (size_t i = 0; i < picked->nr; i++) {
 		const struct offer *o = picked->dirs[i];
-		int rc = get_offer(ctx, profile, o, sk, sealed, guard, arg);
+		int rc = get_offer(ctx, profile, o, sk, sealed);
 		if (rc) {
 			fprintf(stderr, "xfile: stopped after %zu/%zu items at ", i, picked->nr);
 			menu_text(o->path);
@@ -2028,23 +2197,22 @@ static int resolve_selection(struct link_selection *picked, struct offers *live)
 	return 0;
 }
 
-int xp_link_clone(const struct xv_ctx *ctx, const struct xh_config *cfg, const struct xh_node *nodes,
-		  size_t count, const char *host, const char *dir, const char *file, int all, int sealed,
-		  xv_guard guard, void *arg)
+int xp_link_clone(const struct xv_stream *ctx, const struct xh_config *cfg, const struct xh_node *nodes,
+		  size_t count, const char *host, const char *dir, const char *file, int all, int sealed)
 {
 	struct xp_profile p = { .link = cfg, .linked_nodes = nodes };
 	struct offers offers = { 0 }, catalog = { 0 };
 	struct link_selection selected = { 0 };
 	unsigned char needed[XP_MAX_PEERS] = { 0 };
-	unsigned char secret[32];
+	struct xp_device_key *secret;
 	size_t matched = 0;
 	int rc = 0;
-	if (count > XP_MAX_PEERS || (dir && (!xv_path_ok(dir) || all)) ||
-	    (file && (!cfg->git_routes || !xv_path_ok(file) || dir || all)))
+	if (count > XP_MAX_PEERS || (dir && (!xfile_path_ok(dir) || all)) ||
+	    (file && (!cfg->git_routes || !xfile_path_ok(file) || dir || all)))
 		return 2;
 	if (!count)
 		return 5;
-	if (xp_load_secret(secret))
+	if (xp_device_open(&secret))
 		return 4;
 	memcpy(p.workspace, cfg->workspace, sizeof(p.workspace));
 	p.count = count;
@@ -2088,13 +2256,13 @@ int xp_link_clone(const struct xv_ctx *ctx, const struct xh_config *cfg, const s
 	else
 		rc = link_select(&p, &offers, dir, file, all, 0, &selected);
 	if (!rc)
-		rc = fetch_link_selection(ctx, &p, &selected, secret, sealed, guard, arg);
+		rc = fetch_link_selection(ctx, &p, &selected, secret, sealed);
 done:
 	free(selected.dirs);
 	free(catalog.v);
 	for (size_t i = 0; i < offers.n; i++)
 		free(offers.v[i].path);
 	free(offers.v);
-	xf_wipe(secret, sizeof(secret));
+	xp_device_close(secret);
 	return rc;
 }
diff --git a/xfile/transport/xfpeer.h b/xfile/transport/xfpeer.h
new file mode 100644
index 0000000000000000000000000000000000000000..4e08f35817b97eab5cfb61c8a61d33411649781e
--- /dev/null
+++ b/xfile/transport/xfpeer.h
@@ -0,0 +1,16 @@
+#ifndef XF_PEER_H
+#define XF_PEER_H
+#include "xfile/core/item.h"
+#include "xfile/identity/identity.h"
+struct xv_stream;
+struct xh_config;
+struct xh_node;
+int xp_link_serve(const struct xv_stream *, const struct xh_config *, const char *name,
+		  const struct xv_item *offers, size_t count);
+int xp_link_clone(const struct xv_stream *, const struct xh_config *, const struct xh_node *,
+		  size_t count, const char *host, const char *dir, const char *file, int all, int sealed);
+int xp_serve(const struct xv_stream *, int prebound);
+int xp_fetch(const struct xv_stream *ctx, const char *host, const char *dir, const char *file,
+	     int list_only, int json, int sealed, const char *turn);
+int xp_pick_fetch(const struct xv_stream *ctx, const char *host, int sealed, const char *turn);
+#endif
diff --git a/xfile/transport/xfpeer_int.h b/xfile/transport/xfpeer_int.h
new file mode 100644
index 0000000000000000000000000000000000000000..a6b974b943e68e8629dfc94791f9ea554ffabfad
--- /dev/null
+++ b/xfile/transport/xfpeer_int.h
@@ -0,0 +1,15 @@
+#ifndef XF_PEER_INT_H
+#define XF_PEER_INT_H
+#if defined(__APPLE__) && !defined(_DARWIN_C_SOURCE)
+#define _DARWIN_C_SOURCE 1
+#endif
+#include "xfile/transport/xfpeer.h"
+#include "xfile/identity/device-key.h"
+#include "xfile/crypto/xfcrypto.h"
+#include "xfile/identity/profile.h"
+#include "xfile/crypto/noise.h"
+
+int xp_range_serve(const struct xv_stream *, struct xp_session *, const struct xp_profile *,
+		   const struct xp_device_key *, const unsigned char[32],
+		   const unsigned char *, size_t);
+#endif
diff --git a/xfile/xfrange.c b/xfile/transport/xfrange.c
similarity index 77%
rename from xfile/xfrange.c
rename to xfile/transport/xfrange.c
index 11630ecd1071b8ca575024d1d439428c973c0e7a..d66c3d4e7e73fd1a467f622cc22ad90c3bdc9a94 100644
--- a/xfile/xfrange.c
+++ b/xfile/transport/xfrange.c
@@ -4,10 +4,13 @@
 #ifndef _POSIX_C_SOURCE
 #define _POSIX_C_SOURCE 200809L
 #endif
-#include "xfrange.h"
-#include "xfgrant.h"
-#include "xfrelay.h"
-#include "xfrate.h"
+#include "xfile/transport/xfpeer_int.h"
+#include "xfile/identity/device-key.h"
+#include "xfile/vault/stream.h"
+#include "xfile/transport/xfrange.h"
+#include "xfile/transport/xfgrant.h"
+#include "xfile/transport/xfrelay.h"
+#include "xfile/transport/xfrate.h"
 #include <errno.h>
 #include <fcntl.h>
 #include <stdint.h>
@@ -22,6 +25,7 @@
 
 #define RANGE_SIZE (4U * 1024 * 1024)
 #define LANES 4
+#define BLOCK_REPLY_MS 60000
 #define MAP_RECORD 64 /* ciphertext SHA-256 and context-bound MAC; flags are packed separately */
 #define XR_OVERHEAD (256ULL * 1024 * 1024)
 
@@ -61,17 +65,17 @@ static int positioned(int fd, unsigned char *buf, size_t n, uint64_t off, int wr
 	return 0;
 }
 struct serving {
-	const struct xv_ctx *ctx;
+	const struct xv_stream *ctx;
 	const struct xp_profile *profile;
 	struct xp_session *s;
-	const unsigned char *sk;
+	const struct xp_device_key *sk;
 	struct xv_item i;
 	int deputy;
 };
 static int current(const struct serving *v, int force)
 {
 	return v->deputy ? xg_may_send(v->ctx, v->profile, v->sk, v->s->remote, &v->i, force) :
-			   xv_allowed(v->ctx, v->s->remote, v->i.share, v->i.version, v->i.epoch);
+			   xvs_allowed(v->ctx, v->s->remote, v->i.share, v->i.version, v->i.epoch);
 }
 static int send_block(struct serving *v, int fd, uint64_t off, uint64_t left)
 {
@@ -97,13 +101,14 @@ static int send_block(struct serving *v, int fd, uint64_t off, uint64_t left)
 	xf_sha256_final(&hash, data + 1);
 	return xp_send(v->s, data, 33);
 }
-int xp_range_serve(const struct xv_ctx *ctx, struct xp_session *s, const struct xp_profile *p,
-		   const unsigned char sk[32], const unsigned char pk[32], const unsigned char *req, size_t n)
+int xp_range_serve(const struct xv_stream *ctx, struct xp_session *s, const struct xp_profile *p,
+		   const struct xp_device_key *sk, const unsigned char pk[32], const unsigned char *req, size_t n)
 {
 	struct serving v = { .ctx = ctx, .profile = p, .s = s, .sk = sk };
 	unsigned char meta[73] = { 0 }, cmd[9];
 	struct stat sb;
 	int obj = -1, rc, slot;
+	int64_t deadline = s->deadline_ms;
 	uint64_t size;
 	if (n != 73 || req[0] != XR_OPEN)
 		return 6;
@@ -118,12 +123,12 @@ int xp_range_serve(const struct xv_ctx *ctx, struct xp_session *s, const struct
 	if (v.deputy) {
 		rc = current(&v, 1);
 		if (!rc)
-			rc = xv_cached(ctx, v.i.owner, v.i.share, v.i.version, v.i.epoch, &obj, NULL);
+			rc = xvs_cached(ctx, v.i.owner, v.i.share, v.i.version, v.i.epoch, &obj, NULL);
 		meta[0] = XR_DEPUTY;
 	} else {
-		rc = xv_export(ctx, s->remote, v.i.share, v.i.version, v.i.epoch, &obj, meta + 9);
+		rc = xvs_export(ctx, s->remote, v.i.share, v.i.version, v.i.epoch, &obj, meta + 9);
 		if (!rc)
-			rc = xv_digest(ctx, s->remote, v.i.share, v.i.version, v.i.epoch, meta + 41);
+			rc = xvs_digest(ctx, s->remote, v.i.share, v.i.version, v.i.epoch, meta + 41);
 		meta[0] = XR_OWNER;
 	}
 	if (rc) {
@@ -140,6 +145,8 @@ int xp_range_serve(const struct xv_ctx *ctx, struct xp_session *s, const struct
 	xf_wipe(meta + 9, 32);
 	while (!rc && !(rc = xp_recv(s, cmd, sizeof(cmd), &n))) {
 		uint64_t off;
+
+		s->deadline_ms = deadline;
 		if (n == 1 && cmd[0] == XR_FINISH) {
 			rc = code(s, current(&v, 1) ? XR_DENIED : XR_CONFIRMED);
 			break;
@@ -153,7 +160,22 @@ int xp_range_serve(const struct xv_ctx *ctx, struct xp_session *s, const struct
 			rc = code(s, XR_DENIED);
 			break;
 		}
+		/*
+		 * A relay may still be draining the block after our last
+		 * write. Allow one bounded wait for the next command from
+		 * this authenticated reader. Preserve any outer deadline.
+		 */
+		if (!rc && !deadline) {
+			int64_t now = xp_monotonic_ms();
+
+			if (now < 0) {
+				rc = 6;
+				break;
+			}
+			s->deadline_ms = now + BLOCK_REPLY_MS;
+		}
 	}
+	s->deadline_ms = deadline;
 done:
 	xf_wipe(meta, sizeof(meta));
 	if (obj >= 0)
@@ -164,14 +186,14 @@ int xp_range_serve(const struct xv_ctx *ctx, struct xp_session *s, const struct
 
 struct transfer {
 	struct xr_receive *r;
-	uint64_t size;
+	uint64_t size, verified;
 	unsigned blocks, pending;
+	int reporting;
 	int map;
 	unsigned *todo;
 #ifndef NO_PTHREADS
 	pthread_mutex_t bitmap_lock;
 #endif
-	unsigned char mapkey[32];
 };
 struct lane {
 	struct transfer *t;
@@ -186,14 +208,14 @@ static int open_lane(struct lane *lane, int first)
 {
 	struct xr_receive *r = lane->t->r;
 	unsigned char req[73] = { XR_OPEN }, meta[73];
-	int deputy = memcmp(r->source->pub, r->item->owner, 32) != 0;
+	int deputy = r->deputy;
 	uint64_t size;
 	size_t n;
 	int rc;
 	lane->slot = xr_stream_slot(0);
 	if (lane->slot < 0)
 		return 8; /* optional lane can be omitted */
-	rc = xp_connect_session(&lane->s, r->profile, r->source, r->secret);
+	rc = r->connect(r->context, &lane->s);
 	if (rc)
 		return rc;
 	lane->connected = 1;
@@ -215,13 +237,8 @@ static int open_lane(struct lane *lane, int first)
 	size = getnum(meta + 1);
 	if (!size || size > r->item->bytes + XR_OVERHEAD || (!first && size != lane->t->size))
 		goto out;
-	if (!deputy) {
-		if (first) {
-			memcpy(r->key, meta + 9, 32);
-			memcpy(r->item->digest, meta + 41, 32);
-		} else if (memcmp(r->key, meta + 9, 32) || memcmp(r->item->digest, meta + 41, 32))
-			goto out;
-	}
+	if (!deputy && r->metadata(r->context, meta + 9, first))
+		goto out;
 	lane->t->size = size;
 	rc = 0;
 out:
@@ -260,7 +277,7 @@ static void map_mac(const struct transfer *t, unsigned block, const unsigned cha
 	putnum(data, block);
 	putnum(data + 8, t->size);
 	memcpy(data + 16, digest, 32);
-	xf_hmac(t->mapkey, 32, data, sizeof(data), mac);
+	xf_hmac(t->r->map_key, 32, data, sizeof(data), mac);
 }
 static uint64_t record_offset(const struct transfer *t, unsigned block)
 {
@@ -269,6 +286,7 @@ static uint64_t record_offset(const struct transfer *t, unsigned block)
 static int mark_complete(struct transfer *t, unsigned block)
 {
 	unsigned char bits = 0;
+	uint64_t notify = 0;
 	int rc;
 #ifndef NO_PTHREADS
 	if (pthread_mutex_lock(&t->bitmap_lock))
@@ -278,9 +296,28 @@ static int mark_complete(struct transfer *t, unsigned block)
 	bits |= (unsigned char)(1U << (block % 8));
 	if (!rc)
 		rc = positioned(t->map, &bits, 1, block / 8, 1);
+	if (!rc && t->r->progress) {
+		t->verified += block_len(t, block);
+		if (!t->reporting) {
+			t->reporting = 1;
+			notify = t->verified;
+		}
+	}
 #ifndef NO_PTHREADS
 	pthread_mutex_unlock(&t->bitmap_lock);
 #endif
+	/* One reporter across all lanes. Never hold the map lock over I/O.
+	 * Coalesce concurrent updates and flush the total after joining. */
+	if (notify) {
+		t->r->progress(t->r->context, notify, t->size);
+#ifndef NO_PTHREADS
+		pthread_mutex_lock(&t->bitmap_lock);
+#endif
+		t->reporting = 0;
+#ifndef NO_PTHREADS
+		pthread_mutex_unlock(&t->bitmap_lock);
+#endif
+	}
 	return rc;
 }
 static int verified_block(const struct transfer *t, unsigned block)
@@ -369,19 +406,18 @@ static int open_map(struct transfer *t, const char *name)
 		return 7;
 	if (ftruncate(t->map, (off_t)record_offset(t, t->blocks)) || ftruncate(t->r->datafd, (off_t)t->size))
 		return 7;
-	xf_hmac(t->r->vault->wrap, 32, name, strlen(name), t->mapkey);
 	return 0;
 }
-int xp_range_fetch(struct xr_receive *r, int *discard)
+static int fetch_ranges(struct xr_receive *r, int *discard, uint64_t *size)
 {
-	struct transfer t = { .r = r, .map = -1 };
+	struct transfer t = { .r = r, .map = -1, .size = *size };
 	struct lane lanes[LANES] = { { .t = NULL } };
-	int rc, cache = -1;
+	int rc;
 	unsigned i, n = 1;
 	char mapname[90];
 #ifndef NO_PTHREADS
 	unsigned started = 0;
-	int multiplex = strncmp(r->source->endpoint, "relay:", 6) != 0;
+	int multiplex = strncmp(r->endpoint, "relay:", 6) != 0;
 #endif
 	for (i = 0; i < LANES; i++) {
 		lanes[i].t = &t;
@@ -397,18 +433,17 @@ int xp_range_fetch(struct xr_receive *r, int *discard)
 	/* Probe outside any paired stream. Old relays can pair just one
 	 * connection, including while a client waits for the grant below. */
 	if (!multiplex && r->max_lanes > 1 && r->item->bytes > RANGE_SIZE)
-		multiplex = xp_relay_can_multiplex(r->source->endpoint);
+		multiplex = xp_relay_can_multiplex(r->endpoint);
 #endif
-	rc = open_lane(lanes, 1);
+	rc = open_lane(lanes, !t.size);
 	if (rc)
 		goto out;
-	if (!xv_cached(r->vault, r->item->owner, r->item->share, r->item->version, r->item->epoch, &cache, NULL)) {
-		close(cache);
+	if (r->cached(r->context)) {
 		rc = finish_lane(lanes);
 		close_lane(lanes);
 		if (rc)
 			goto out;
-		rc = xv_apply_cached(r->vault, r->item, r->sealed, r->guard, r->guard_arg);
+		rc = r->apply(r->context, 1);
 		if (rc != 5 && rc != 6)
 			goto out;
 		rc = open_lane(lanes, 0);
@@ -424,7 +459,11 @@ int xp_range_fetch(struct xr_receive *r, int *discard)
 	for (i = 0; i < t.blocks; i++) {
 		if (!verified_block(&t, i))
 			t.todo[t.pending++] = i;
+		else
+			t.verified += block_len(&t, i);
 	}
+	if (t.verified && r->progress)
+		r->progress(r->context, t.verified, t.size);
 #ifndef NO_PTHREADS
 	if (multiplex) {
 		while (n < LANES && n < r->max_lanes && n < t.pending) {
@@ -459,14 +498,25 @@ int xp_range_fetch(struct xr_receive *r, int *discard)
 	for (i = 1; i <= started; i++)
 		pthread_join(lanes[i].thread, NULL);
 #endif
-	for (i = 0; i < n; i++)
-		if (lanes[i].rc && (!rc || lanes[i].rc == 5))
-			rc = lanes[i].rc;
+	/* Join every worker before reconnecting. A denial, bad frame,
+	 * timeout or local error on any lane precludes automatic retry. */
+	for (i = 0; i < n; i++) {
+		int err = lanes[i].rc;
+
+		if (!err)
+			continue;
+		if (err == 6 && lanes[i].s.lease && lanes[i].s.disconnected)
+			err = XP_IO_CLOSED;
+		if (!rc || rc == XP_IO_CLOSED || err == 5)
+			rc = err;
+	}
+	*size = t.size;
 	if (!rc && (fsync(r->datafd) || lseek(r->datafd, 0, SEEK_SET) < 0))
 		rc = 7;
 	if (!rc) {
-		rc = xv_receive(r->vault, r->item->owner, r->item, r->key, r->datafd,
-				r->sealed, r->guard, r->guard_arg);
+		if (r->progress)
+			r->progress(r->context, t.verified, t.size);
+		rc = r->apply(r->context, 0);
 		if (rc == 5 || rc == 6)
 			*discard = 1;
 	}
@@ -490,6 +540,20 @@ int xp_range_fetch(struct xr_receive *r, int *discard)
 	pthread_mutex_destroy(&t.bitmap_lock);
 #endif
 	free(t.todo);
-	xf_wipe(t.mapkey, 32);
 	return rc == 8 ? 5 : rc;
 }
+
+int xp_range_fetch(struct xr_receive *r, int *discard)
+{
+	uint64_t size = 0;
+	int rc = fetch_ranges(r, discard, &size);
+
+	/*
+	 * Retry one interrupted TURN download, with a new allocation and
+	 * peer handshake. Preserve the selected revision, size and metadata.
+	 * The new reader rechecks the map and hashes each completed block.
+	 */
+	if (rc == XP_IO_CLOSED && !*discard)
+		rc = fetch_ranges(r, discard, &size);
+	return rc == XP_IO_CLOSED ? 5 : rc;
+}
diff --git a/xfile/transport/xfrange.h b/xfile/transport/xfrange.h
new file mode 100644
index 0000000000000000000000000000000000000000..f0c61bb2b06ec4761f32f4163a0a2fa0e42843dd
--- /dev/null
+++ b/xfile/transport/xfrange.h
@@ -0,0 +1,33 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+#ifndef XF_RANGE_H
+#define XF_RANGE_H
+#include "xfile/core/item.h"
+struct xp_session;
+
+enum xr_packet {
+	XR_LIST = 48, XR_CAPS, XR_OPEN, XR_OWNER, XR_DEPUTY, XR_BLOCK,
+	XR_DATA, XR_HASH, XR_FINISH, XR_CONFIRMED, XR_DENIED, XR_BUSY
+};
+/*
+ * One synchronous download. The caller owns the item and open spool.
+ * Only the peer adapter can open a session, bind metadata to the selected
+ * item or commit it. Only progress may run on a worker lane. After a TURN
+ * disconnect, metadata must still match the first authenticated response.
+ */
+struct xr_receive {
+	void *context;
+	int (*connect)(void *, struct xp_session *);
+	int (*metadata)(void *, const unsigned char *, int first);
+	int (*cached)(void *);
+	int (*apply)(void *, int from_cache);
+	/* Serialized counts of verified ciphertext, including resumed ranges. */
+	void (*progress)(void *, uint64_t, uint64_t);
+	const unsigned char *map_key; /* One bitmap, borrowed until return. */
+	const struct xv_item *item;
+	const char *endpoint;
+	int deputy, partdir, datafd;
+	unsigned max_lanes;
+	const char *partname;
+};
+int xp_range_fetch(struct xr_receive *, int *discard);
+#endif
diff --git a/xfile/xfrate.c b/xfile/transport/xfrate.c
similarity index 98%
rename from xfile/xfrate.c
rename to xfile/transport/xfrate.c
index bf002067421a05bf8ff9cfd48d3132d722e4367a..f4051c57662139c20cba8eaa5f3a8d3c1ad0b797 100644
--- a/xfile/xfrate.c
+++ b/xfile/transport/xfrate.c
@@ -2,8 +2,8 @@
 #ifndef _POSIX_C_SOURCE
 #define _POSIX_C_SOURCE 200809L
 #endif
-#include "xfrate.h"
-#include "xfpeer_int.h"
+#include "xfile/transport/xfrate.h"
+#include "xfile/transport/xfpeer_int.h"
 #include <errno.h>
 #include <fcntl.h>
 #include <stdio.h>
diff --git a/xfile/xfrate.h b/xfile/transport/xfrate.h
similarity index 100%
rename from xfile/xfrate.h
rename to xfile/transport/xfrate.h
diff --git a/xfile/xfrelay.c b/xfile/transport/xfrelay.c
similarity index 84%
rename from xfile/xfrelay.c
rename to xfile/transport/xfrelay.c
index 07719c1724b42248550825ab94128b19eedfa027..9db82a3721622e7c72e28e7e71bc548f11f15399 100644
--- a/xfile/xfrelay.c
+++ b/xfile/transport/xfrelay.c
@@ -1,12 +1,13 @@
 /* The relay pairs two outbound sockets. It never dials another host or
  * receives a vault key. A relay key controls admission to this single lane.
  * Only the Noise endpoint authenticates the peer and authorizes an item. */
-#include "xfrelay.h"
-#include "xfrate.h"
+#include "xfile/transport/xfrelay.h"
+#include "xfile/transport/xfrate.h"
 #ifndef NO_PTHREADS
 #include <pthread.h>
 #endif
-#include "xfcrypto.h"
+#include "xfile/crypto/xfcrypto.h"
+#include "xfile/crypto/noise.h"
 #include <errno.h>
 #include <fcntl.h>
 #include <poll.h>
@@ -23,20 +24,6 @@
 # define MSG_NOSIGNAL 0
 #endif
 
-static int transfer(int fd, unsigned char *buf, size_t len, int writing)
-{
-	while (len) {
-		ssize_t n = writing ? send(fd, buf, len, MSG_NOSIGNAL) : recv(fd, buf, len, 0);
-		if (n < 0 && errno == EINTR)
-			continue;
-		if (n <= 0)
-			return -1;
-		buf += n;
-		len -= (size_t)n;
-	}
-	return 0;
-}
-
 static int timeout_fd(int fd, int seconds)
 {
 	struct timeval t = { 0, 0 };
@@ -83,14 +70,19 @@ static int same_mac(const unsigned char a[32], const unsigned char b[32])
 }
 
 /* domain byte, publisher/client role, independent server and client nonces. */
-static int authenticate(int fd, const unsigned char key[32], int server, int role)
+static int authenticate(int fd, const unsigned char key[32], int server, int role, int timeout)
 {
 	unsigned char transcript[66] = { 0 }, reply[65], tag[32];
 	int result = -1;
+	int64_t deadline = xp_monotonic_ms();
+
+	if (deadline < 0)
+		return -1;
+	deadline += timeout;
 	transcript[0] = 'C';
 	if (server) {
-		if (xf_random(transcript + 2, 32) || transfer(fd, transcript + 2, 32, 1) ||
-		    transfer(fd, reply, sizeof(reply), 0) || reply[0] > RELAY_PROBE)
+		if (xf_random(transcript + 2, 32) || xp_pair_io(fd, transcript + 2, 32, 1, deadline) ||
+		    xp_pair_io(fd, reply, sizeof(reply), 0, deadline) || reply[0] > RELAY_PROBE)
 			goto done;
 #ifdef NO_PTHREADS
 		if (reply[0] == RELAY_PROBE)
@@ -103,15 +95,15 @@ static int authenticate(int fd, const unsigned char key[32], int server, int rol
 			goto done;
 		transcript[0] = 'S';
 		xf_hmac(key, 32, transcript, sizeof(transcript), tag);
-		if (transfer(fd, tag, 32, 1))
+		if (xp_pair_io(fd, tag, 32, 1, deadline))
 			goto done;
 	} else {
-		if (transfer(fd, transcript + 2, 32, 0) || xf_random(transcript + 34, 32))
+		if (xp_pair_io(fd, transcript + 2, 32, 0, deadline) || xf_random(transcript + 34, 32))
 			goto done;
 		reply[0] = transcript[1] = (unsigned char)role;
 		memcpy(reply + 1, transcript + 34, 32);
 		xf_hmac(key, 32, transcript, sizeof(transcript), reply + 33);
-		if (transfer(fd, reply, sizeof(reply), 1) || transfer(fd, reply, 32, 0))
+		if (xp_pair_io(fd, reply, sizeof(reply), 1, deadline) || xp_pair_io(fd, reply, 32, 0, deadline))
 			goto done;
 		transcript[0] = 'S';
 		xf_hmac(key, 32, transcript, sizeof(transcript), tag);
@@ -140,7 +132,7 @@ int xp_relay_can_multiplex(const char *ep)
 		memcpy(addr + 4, ep + 6, strlen(ep + 6) + 1);
 		fd = xp_socket_open(addr, 0);
 		if (fd >= 0 && !timeout_fd(fd, 1))
-			ok = authenticate(fd, key, 0, RELAY_PROBE) == RELAY_PROBE;
+			ok = authenticate(fd, key, 0, RELAY_PROBE, 1000) == RELAY_PROBE;
 	}
 	if (fd >= 0)
 		close(fd);
@@ -162,8 +154,8 @@ int xp_relay_stream(const char *ep, int publish)
 	memcpy(addr, "tcp:", 4);
 	memcpy(addr + 4, ep + 6, strlen(ep + 6) + 1);
 	fd = xp_socket_open(addr, 0);
-	if (fd >= 0 && (authenticate(fd, key, 0, publish) < 0 || timeout_fd(fd, publish ? 80 : 10) ||
-			transfer(fd, &ack, 1, 0) || ack != 0xa1 || timeout_fd(fd, 15))) {
+	if (fd >= 0 && (authenticate(fd, key, 0, publish, 15000) < 0 || timeout_fd(fd, publish ? 80 : 10) ||
+			xp_pair_io(fd, &ack, 1, 0, 0) || ack != 0xa1 || timeout_fd(fd, 15))) {
 		close(fd);
 		fd = -1;
 	}
@@ -251,10 +243,28 @@ static void pop_wait(struct relay_queue *q)
 	memmove(q->wait, q->wait + 1, q->count * sizeof(q->wait[0]));
 }
 
+/* Until the pairing ACK neither endpoint sends application data.
+ * Discard disconnected waiters before matching a restarted publisher. */
+static void expire_waiters(struct relay_queue *q, uint64_t now, unsigned limit)
+{
+	while (q->count) {
+		struct pollfd p = { q->wait[0].fd, POLLIN, 0 };
+		int ready;
+
+		do {
+			ready = poll(&p, 1, 0);
+		} while (ready < 0 && errno == EINTR);
+		if (!ready && now - q->wait[0].since < limit)
+			break;
+		close(p.fd);
+		pop_wait(q);
+	}
+}
+
 static void start_pair(int pair[2])
 {
 	unsigned char ack = 0xa1;
-	if (!transfer(pair[0], &ack, 1, 1) && !transfer(pair[1], &ack, 1, 1))
+	if (!xp_pair_io(pair[0], &ack, 1, 1, 0) && !xp_pair_io(pair[1], &ack, 1, 1, 0))
 		xp_relay_pump(pair);
 }
 
@@ -358,13 +368,8 @@ int xp_relay_run(const char *ep)
 		struct pollfd p = { listener, POLLIN, 0 };
 		int fd, role, r = poll(&p, 1, 1000);
 		uint64_t now = xr_clock_ms();
-		for (i = 0; i < 2; i++) {
-			struct relay_queue *q = &queue[i];
-			while (q->count && now - q->wait[0].since >= (i ? 70000U : 8000U)) {
-				close(q->wait[0].fd);
-				pop_wait(q);
-			}
-		}
+		expire_waiters(&queue[0], now, 8000);
+		expire_waiters(&queue[1], now, 70000);
 		if (r < 0 && errno == EINTR)
 			continue;
 		if (r < 0 || (p.revents & (POLLERR | POLLHUP | POLLNVAL)))
@@ -378,7 +383,10 @@ int xp_relay_run(const char *ep)
 			close(fd);
 			continue;
 		}
-		role = authenticate(fd, key, 1, 0);
+		role = authenticate(fd, key, 1, 0, 3000);
+		now = xr_clock_ms();
+		expire_waiters(&queue[0], now, 8000);
+		expire_waiters(&queue[1], now, 70000);
 		if (role == RELAY_PROBE || role < 0 || queue[role].count >= RELAY_CAPACITY) {
 			close(fd);
 			continue;
diff --git a/xfile/xfrelay.h b/xfile/transport/xfrelay.h
similarity index 100%
rename from xfile/xfrelay.h
rename to xfile/transport/xfrelay.h
diff --git a/xfile/xfrgit.c b/xfile/transport/xfrgit.c
similarity index 88%
rename from xfile/xfrgit.c
rename to xfile/transport/xfrgit.c
index 598999a870fc31a04ca61fc872fa9ad7228e182c..8fa5afc4844e0311c3c780078d8cc04ba05474dc 100644
--- a/xfile/xfrgit.c
+++ b/xfile/transport/xfrgit.c
@@ -8,7 +8,7 @@
 #if defined(__APPLE__) && !defined(_DARWIN_C_SOURCE)
 #define _DARWIN_C_SOURCE 1
 #endif
-#include "xfrgit.h"
+#include "xfile/transport/xfrgit.h"
 #include <errno.h>
 #include <fcntl.h>
 #include <ftw.h>
@@ -26,6 +26,10 @@
 #include <unistd.h>
 #ifdef __APPLE__
 #include <mach-o/dyld.h>
+#include <spawn.h>
+#if defined(POSIX_SPAWN_SETEXEC) && defined(POSIX_SPAWN_CLOEXEC_DEFAULT)
+#define XFILE_SPAWN_EXEC
+#endif
 #endif
 #ifdef __linux__
 #include <sys/syscall.h>
@@ -37,7 +41,20 @@ extern char **environ;
 #define XG_TIMEOUT 30
 #define XG_FILE_LIMIT (4U * 1024U * 1024U)
 
+/* A Git helper runs in a separate process group. Defer foreground
+ * cancellation until its owner can terminate and reap it, then propagate
+ * the original signal through the caller's terminal and lock handlers. */
+static volatile sig_atomic_t interrupted;
+
+static void interrupt_client(int sig)
+{
+	if (!interrupted)
+		interrupted = sig;
+}
+
 struct scratch {
+	struct sigaction old_int, old_term;
+	int interruptible;
 	char path[4096], git[4096], helpers[4112], protocols[48];
 	char *searchpath;
 	char **env;
@@ -138,7 +155,10 @@ static int self_git(char *buf, size_t cap)
 	(void)cap;
 	return 0;
 #endif
-	return *buf == '/' && strrchr(buf, '/') && !strcmp(strrchr(buf, '/') + 1, "git");
+	if (*buf != '/' || strcmp(strrchr(buf, '/') + 1, "xfile-engine"))
+		return 0;
+	memcpy(strrchr(buf, '/') + 1, "git", 4);
+	return !access(buf, X_OK);
 }
 
 static int allowed_protocol(const char *list, const char *name)
@@ -159,27 +179,12 @@ static int allowed_protocol(const char *list, const char *name)
 
 static int init_exec(struct scratch *s)
 {
-	const char *path = getenv("PATH"), *p;
-	int native;
+	const char *path = getenv("PATH");
 	size_t n = 0, used = 0;
 
-	p = path;
-	native = self_git(s->git, sizeof(s->git));
-	if (!native) {
-		while (p && *p) {
-			size_t len = strcspn(p, ":");
-			if (*p == '/' && len + 5 < sizeof(s->git)) {
-				memcpy(s->git, p, len);
-				memcpy(s->git + len, "/git", 5);
-				if (!access(s->git, X_OK))
-					break;
-			}
-			p = p[len] ? p + len + 1 : NULL;
-		}
-		if (!p || !*p)
-			return 7;
-	}
-	if (native) {
+	if (!self_git(s->git, sizeof(s->git)))
+		return 7;
+	{
 		char helper[4130];
 		size_t dirlen = (size_t)(strrchr(s->git, '/') - s->git);
 		size_t needed = dirlen + (path ? strlen(path) : 0) + 7;
@@ -247,6 +252,7 @@ static int64_t now_ms(void)
 	return (int64_t)t.tv_sec * 1000 + t.tv_nsec / 1000000;
 }
 
+#if !defined(XFILE_SPAWN_EXEC)
 static void close_extra(long limit)
 {
 #if defined(__linux__) && defined(SYS_close_range)
@@ -257,6 +263,8 @@ static void close_extra(long limit)
 		close(fd);
 }
 
+#endif
+
 /* Never forward helper stderr. It can contain credential-bearing URLs,
  * proxy settings or arbitrary text supplied by a remote. */
 struct transport_error {
@@ -325,6 +333,11 @@ static int command_until(const struct scratch *s, const char *cwd, const char *c
 	struct stat st;
 	struct rlimit filesize;
 	long maxfd = sysconf(_SC_OPEN_MAX);
+#if defined(XFILE_SPAWN_EXEC)
+	posix_spawnattr_t attr;
+	posix_spawn_file_actions_t actions;
+	int have_attr = 0, have_actions = 0;
+#endif
 	int64_t start = now_ms();
 	int64_t deadline = remote_deadline ? remote_deadline : start + XG_TIMEOUT * 1000;
 	/* A local receive-pack updates the real server's packed-refs. A size
@@ -333,7 +346,7 @@ static int command_until(const struct scratch *s, const char *cwd, const char *c
 
 	err.used = 0;
 	*n = 0;
-	if (start < 0 || maxfd < 3 || getrlimit(RLIMIT_FSIZE, &filesize))
+	if ((s->interruptible && interrupted) || start < 0 || maxfd < 3 || getrlimit(RLIMIT_FSIZE, &filesize))
 		return 7;
 	if (filesize.rlim_cur > XG_FILE_LIMIT)
 		filesize.rlim_cur = XG_FILE_LIMIT;
@@ -360,16 +373,43 @@ static int command_until(const struct scratch *s, const char *cwd, const char *c
 		goto finish;
 	infd = fileno(in);
 	outfd = fileno(capture);
+#if defined(XFILE_SPAWN_EXEC)
+	/*
+	 * On Darwin _SC_OPEN_MAX may exceed a million even with only
+	 * three open files. Avoid spending the request deadline closing
+	 * unused descriptors. Retain only the redirected standard streams.
+	 */
+	if (posix_spawnattr_init(&attr))
+		goto finish;
+	have_attr = 1;
+	if (posix_spawnattr_setflags(&attr, POSIX_SPAWN_SETEXEC |
+				    POSIX_SPAWN_CLOEXEC_DEFAULT) ||
+	    posix_spawn_file_actions_init(&actions))
+		goto finish;
+	have_actions = 1;
+	for (int i = 0; i < 3; i++)
+		if (posix_spawn_file_actions_addinherit_np(&actions, i))
+			goto finish;
+#endif
 	pid = fork();
 	if (pid < 0)
 		goto finish;
 	if (!pid) {
+		if (s->interruptible) {
+			signal(SIGINT, SIG_DFL);
+			signal(SIGTERM, SIG_DFL);
+		}
 		if (setpgid(0, 0) || (limit_files && setrlimit(RLIMIT_FSIZE, &filesize)) ||
 		    dup2(infd, 0) < 0 || dup2(outfd, 1) < 0 ||
 		    dup2(errfd, 2) < 0)
 			_exit(127);
+#if defined(XFILE_SPAWN_EXEC)
+		/* SETEXEC replaces this child, preserving its resource limits. */
+		posix_spawn(NULL, s->git, &actions, &attr, (char *const *)argv, s->env);
+#else
 		close_extra(maxfd);
 		execve(s->git, (char *const *)argv, s->env);
+#endif
 		_exit(127);
 	}
 	close(errfd);
@@ -378,15 +418,10 @@ static int command_until(const struct scratch *s, const char *cwd, const char *c
 	for (;;) {
 		int64_t now;
 		const struct timespec pause = { 0, 3000000 };
-		if (err_read >= 0)
-			drain_errors(err_read, &err);
-		done = waitpid(pid, &status, WNOHANG);
-		if (done == pid)
-			break;
-		if (done < 0 && errno != EINTR)
-			goto finish;
+		/* Keep the group leader waitable until cancellation is checked.
+		 * Never signal a process ID after it has been reaped. */
 		now = now_ms();
-		if (now < 0 || now >= deadline ||
+		if ((s->interruptible && interrupted) || now < 0 || now >= deadline ||
 		    fstat(fileno(capture), &st) || (uintmax_t)st.st_size > cap) {
 			kill(-pid, SIGKILL);
 			kill(pid, SIGKILL);
@@ -395,6 +430,13 @@ static int command_until(const struct scratch *s, const char *cwd, const char *c
 			rc = (now >= 0 && now < deadline) ? 6 : 5;
 			goto finish;
 		}
+		if (err_read >= 0)
+			drain_errors(err_read, &err);
+		done = waitpid(pid, &status, WNOHANG);
+		if (done == pid)
+			break;
+		if (done < 0 && errno != EINTR)
+			goto finish;
 		nanosleep(&pause, NULL);
 	}
 	if (fstat(fileno(capture), &st) || st.st_size < 0)
@@ -408,6 +450,12 @@ static int command_until(const struct scratch *s, const char *cwd, const char *c
 		goto finish;
 	rc = WIFEXITED(status) && !WEXITSTATUS(status) ? 0 : 5;
 finish:
+#if defined(XFILE_SPAWN_EXEC)
+	if (have_actions)
+		posix_spawn_file_actions_destroy(&actions);
+	if (have_attr)
+		posix_spawnattr_destroy(&attr);
+#endif
 	if (in)
 		fclose(in);
 	if (capture)
@@ -479,6 +527,12 @@ static void cleanup(struct scratch *s)
 		nftw(s->path, remove_entry, 8, FTW_DEPTH | FTW_PHYS);
 	free(s->env);
 	free(s->searchpath);
+	if (s->interruptible) {
+		sigaction(SIGTERM, &s->old_term, NULL);
+		sigaction(SIGINT, &s->old_int, NULL);
+		if (interrupted)
+			raise(interrupted);
+	}
 }
 
 static int origin_error(const char *reason)
@@ -501,6 +555,22 @@ static int prepare(struct scratch *s, const struct xg_remote *r)
 		return origin_error("an absolute working tree path is required");
 	if (!url_ok(r->url))
 		return origin_error("remote.origin.url must be a valid HTTPS, SSH or absolute local URL/path");
+	if (r->foreground_client) {
+		struct sigaction sa = { 0 };
+
+		sa.sa_handler = interrupt_client;
+		sigemptyset(&sa.sa_mask);
+		sigaddset(&sa.sa_mask, SIGINT);
+		sigaddset(&sa.sa_mask, SIGTERM);
+		interrupted = 0;
+		if (sigaction(SIGINT, &sa, &s->old_int))
+			return 7;
+		if (sigaction(SIGTERM, &sa, &s->old_term)) {
+			sigaction(SIGINT, &s->old_int, NULL);
+			return 7;
+		}
+		s->interruptible = 1;
+	}
 	rc = init_exec(s);
 	if (rc)
 		return rc;
diff --git a/xfile/xfrgit.h b/xfile/transport/xfrgit.h
similarity index 91%
rename from xfile/xfrgit.h
rename to xfile/transport/xfrgit.h
index a54abb43c21e3827cb4b158be863fe584b84295a..78560133de62dec988457d8ff9871e915cbcbb11 100644
--- a/xfile/xfrgit.h
+++ b/xfile/transport/xfrgit.h
@@ -8,6 +8,7 @@
 struct xg_remote {
 	const char *root;
 	const char *url;
+	int foreground_client; /* Single-threaded discovery before starting data lanes. */
 };
 struct xg_ref {
 	char name[180];
diff --git a/xfile/xfrnet.c b/xfile/transport/xfrnet.c
similarity index 95%
rename from xfile/xfrnet.c
rename to xfile/transport/xfrnet.c
index 83a8fb3c86655d9fea0c90fedfa8a6ac1fd05cfb..329594c895445e6fa01e0f7d68a79510712220a4 100644
--- a/xfile/xfrnet.c
+++ b/xfile/transport/xfrnet.c
@@ -5,9 +5,10 @@
 #ifndef _POSIX_C_SOURCE
 #define _POSIX_C_SOURCE 200809L
 #endif
-#include "xfrnet.h"
-#include "xflink-transport.h"
-#include "xfrelay.h"
+#include "xfile/transport/xfrnet.h"
+#include "xfile/identity/device-key.h"
+#include "xfile/transport/xflink-transport.h"
+#include "xfile/transport/xfrelay.h"
 #include <arpa/inet.h>
 #include <errno.h>
 #include <fcntl.h>
@@ -74,10 +75,9 @@ static void discover(struct xg_route *r, const char *stun)
 	unsigned char tx[20] = { 0, 1 }, reply[1536];
 	struct addrinfo hints = { 0 }, *list;
 	int64_t end;
-	if (stun && !strcmp(stun, "off"))
+	/* Address observation discloses our IP. Require an explicit server. */
+	if (!stun || !*stun || !strcmp(stun, "off"))
 		return;
-	if (!stun || !*stun)
-		stun = "stun.cloudflare.com:3478";
 	if (snprintf(endpoint, sizeof(endpoint), "tcp:%s", stun) >= (int)sizeof(endpoint) ||
 	    xp_endpoint(endpoint, host, sizeof(host), service) != 0)
 		return;
@@ -253,14 +253,14 @@ int xn_reverse_offer(int fd, const unsigned char token[32], const unsigned char
 
 /* There is one non-blocking listener per publication so parallel range
  * threads cannot steal a different publisher's first-contact stream. */
-int xn_reverse_take(const struct xh_node *node, const unsigned char secret[32])
+int xn_reverse_take(const struct xh_node *node, const struct xp_device_key *secret)
 {
 	struct pollfd p = { node->reverse_fd, POLLIN, 0 };
 	int64_t end = xp_monotonic_ms() + 12000;
 	unsigned char self[32];
 	if (p.fd < 0)
 		return -1;
-	xf_public(self, secret);
+	xp_device_public(self, secret);
 	for (;;) {
 		unsigned char msg[48], tag[32], receipt[32];
 		int64_t left = end - xp_monotonic_ms(), header_end;
diff --git a/xfile/xfrnet.h b/xfile/transport/xfrnet.h
similarity index 60%
rename from xfile/xfrnet.h
rename to xfile/transport/xfrnet.h
index d8da91ff0cde8adb3aa761ef20f5a902fb5e399e..71a92dac31705d4b25aaa8904812ec746064a8ea 100644
--- a/xfile/xfrnet.h
+++ b/xfile/transport/xfrnet.h
@@ -2,7 +2,8 @@
 #ifndef XFILE_REMOTE_NET_H
 #define XFILE_REMOTE_NET_H
 
-#include "xfhub.h"
+#include "xfile/transport/xfhub.h"
+#include "xfile/identity/device-key.h"
 
 struct xg_route {
 	char lan[64], wan[64];
@@ -15,18 +16,18 @@ int xn_open(struct xg_route *route, const char *stun);
 int xn_listen_like(struct xg_route *route, const struct xg_route *observation);
 int xn_socket_options(int);
 int xn_dial(const char *address, uint16_t port);
-/* The launcher unlocks the identity before forking. A worker must not call
- * an OS key store after fork; ready_fd acknowledges its initialized listener. */
-int xn_serve(const struct xv_ctx *, const struct xh_config *, const struct xv_item *,
-	     size_t, int listener, const unsigned char secret[32], int ready_fd, int background,
+/* Borrow the device handle from the launcher. Signal readiness through
+ * ready_fd only after the worker has initialized its listener. */
+int xn_serve(const struct xv_stream *, const struct xh_config *, const struct xv_item *,
+	     size_t, int listener, const struct xp_device_key *secret, int ready_fd, int background,
 	     int (*allowed)(void *, const unsigned char[32]), void *);
-int xn_reverse_serve(const struct xv_ctx *, const struct xh_config *, const struct xv_item *,
+int xn_reverse_serve(const struct xv_stream *, const struct xh_config *, const struct xv_item *,
 		     size_t, const struct xg_route *, const unsigned char recipient[32],
 		     const unsigned char challenge[16], uint64_t until_epoch,
-		     const unsigned char secret[32]);
+		     const struct xp_device_key *secret);
 int xn_reverse_offer(int fd, const unsigned char token[32], const unsigned char publisher[32],
 		     const unsigned char recipient[32], const unsigned char challenge[16],
 		     int64_t deadline);
-int xn_reverse_take(const struct xh_node *, const unsigned char secret[32]);
+int xn_reverse_take(const struct xh_node *, const struct xp_device_key *secret);
 
 #endif
diff --git a/xfile/xfrpublish.c b/xfile/transport/xfrpublish.c
similarity index 93%
rename from xfile/xfrpublish.c
rename to xfile/transport/xfrpublish.c
index 9642da475b1813255300eadf34ef68d252699f84..e1bfa3a3cea9de94d10ea65b356ad86d826e0c2a 100644
--- a/xfile/xfrpublish.c
+++ b/xfile/transport/xfrpublish.c
@@ -1,12 +1,14 @@
 /* SPDX-License-Identifier: GPL-2.0-only */
 #include "git-compat-util.h"
-#include "xfbulletin.h"
-#include "xfrpublish.h"
+#include "xfile/vault/stream.h"
+#include "xfile/identity/device-key.h"
+#include "xfile/transport/xfbulletin.h"
+#include "xfile/transport/xfrpublish.h"
 #ifndef NO_PTHREADS
 #include <pthread.h>
 
 struct publisher {
-	const struct xv_ctx *ctx;
+	const struct xv_stream *ctx;
 	struct xh_config cfg;
 	const struct xv_item *items;
 	const char *name;
@@ -16,7 +18,7 @@ struct publisher {
 	FILE *granted;
 	pid_t direct, reverse[XP_MAX_PEERS];
 	unsigned char peers[XP_MAX_PEERS][32];
-	unsigned char secret[32];
+	struct xp_device_key *secret;
 };
 static volatile sig_atomic_t stopping;
 
@@ -256,7 +258,7 @@ static void reverse_worker(const struct xg_route *route, const unsigned char pee
 		close(p->listener);
 		rc = xn_reverse_serve(p->ctx, &p->cfg, p->items, p->nr, route, peer,
 				      challenge, (uint64_t)time(NULL) + 180, p->secret);
-		xf_wipe(p->secret, sizeof(p->secret));
+		xp_device_close(p->secret);
 		_exit(rc);
 	}
 	if (pid > 0) {
@@ -288,7 +290,7 @@ static int start_direct(struct publisher *p, int ack)
 			_exit(7);
 		rc = xn_serve(p->ctx, &p->cfg, p->items, p->nr, p->listener,
 			      p->secret, ready[1], p->background, allowed_key, p);
-		xf_wipe(p->secret, sizeof(p->secret));
+		xp_device_close(p->secret);
 		_exit(rc);
 	}
 	if (p->direct < 0)
@@ -357,7 +359,7 @@ static void stop_workers(struct publisher *p)
 static int check_catalog(void *data)
 {
 	struct publisher *p = data;
-	return xv_check_publication(p->ctx, p->items, p->nr);
+	return xvs_check_publication(p->ctx, p->items, p->nr);
 }
 
 static int reconnect(struct publisher *p, struct xb_owner *owner)
@@ -487,13 +489,11 @@ static int serve(struct publisher *p, struct xb_owner *owner, int state_fd, int
 	sigaction(SIGTERM, &oldterm, NULL);
 	return rc;
 }
-#endif
 
-int xg_publish_service(const struct xv_ctx *ctx, const struct xh_config *cfg,
+int xg_publish_service(const struct xv_stream *ctx, const struct xh_config *cfg,
 		       const char *name, const struct xv_item *items, size_t nr,
 		       int state_fd, int foreground, int (*on_ready)(void *), void *data)
 {
-#ifndef NO_PTHREADS
 	struct publisher p = { .ctx = ctx, .cfg = *cfg, .items = items, .nr = nr, .name = name };
 	struct xg_remote remote = { .root = cfg->git_root, .url = cfg->git_origin };
 	struct xb_owner *owner = NULL;
@@ -501,14 +501,12 @@ int xg_publish_service(const struct xv_ctx *ctx, const struct xh_config *cfg,
 	int rc;
 	p.state_fd = state_fd;
 	p.background = !foreground;
-	/* Unlock in the original process. macOS Security/CoreFoundation APIs
-	 * must not be called from the forked supervisor or its data workers. */
-	if (xp_load_secret(p.secret)) {
-		xf_wipe(p.secret, sizeof(p.secret));
+	/* Pin one device identity for the publication. Workers inherit the
+	 * same handle even if the on-disk state changes after the fork. */
+	if (xp_device_open(&p.secret))
 		return 4;
-	}
 	if (pipe(p.life)) {
-		xf_wipe(p.secret, sizeof(p.secret));
+		xp_device_close(p.secret);
 		return 7;
 	}
 	p.granted = tmpfile();
@@ -552,7 +550,7 @@ int xg_publish_service(const struct xv_ctx *ctx, const struct xh_config *cfg,
 					_exit(7);
 				}
 				rc = serve(&p, owner, state_fd, ack[1], on_ready, data);
-				xf_wipe(p.secret, sizeof(p.secret));
+				xp_device_close(p.secret);
 				_exit(rc);
 			}
 			close(ack[1]);
@@ -590,9 +588,17 @@ int xg_publish_service(const struct xv_ctx *ctx, const struct xh_config *cfg,
 	if (p.life[1] >= 0)
 		close(p.life[1]);
 	xf_wipe(&p.cfg, sizeof(p.cfg));
-	xf_wipe(p.secret, sizeof(p.secret));
+	xp_device_close(p.secret);
 	return rc;
+}
 #else
-	return error("XFile Git rendezvous requires POSIX threads");
-#endif
+int xg_publish_service(const struct xv_stream *ctx UNUSED,
+		       const struct xh_config *cfg UNUSED, const char *name UNUSED,
+		       const struct xv_item *items UNUSED, size_t nr UNUSED,
+		       int state_fd UNUSED, int foreground UNUSED,
+		       int (*on_ready)(void *) UNUSED, void *data UNUSED)
+{
+	error("XFile Git rendezvous requires POSIX threads");
+	return 7;
 }
+#endif
diff --git a/xfile/xfrpublish.h b/xfile/transport/xfrpublish.h
similarity index 63%
rename from xfile/xfrpublish.h
rename to xfile/transport/xfrpublish.h
index 30b3308432a664e74ff2290bf672b1d8fff1ce52..e02f51632a4aad041dd3c46efb60ec8cc1844405 100644
--- a/xfile/xfrpublish.h
+++ b/xfile/transport/xfrpublish.h
@@ -1,8 +1,8 @@
 /* SPDX-License-Identifier: GPL-2.0-only */
 #ifndef XF_REMOTE_PUBLISH_H
 #define XF_REMOTE_PUBLISH_H
-#include "xfhub.h"
-int xg_publish_service(const struct xv_ctx *, const struct xh_config *, const char *name,
+#include "xfile/transport/xfhub.h"
+int xg_publish_service(const struct xv_stream *, const struct xh_config *, const char *name,
 		       const struct xv_item *, size_t, int state_fd, int foreground,
 		       int (*on_ready)(void *), void *data);
 #endif
diff --git a/xfile/transport/xfturn.c b/xfile/transport/xfturn.c
new file mode 100644
index 0000000000000000000000000000000000000000..91f3f297a11f63bb71e03ace9a199bfe915d3d2c
--- /dev/null
+++ b/xfile/transport/xfturn.c
@@ -0,0 +1,380 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+/*
+ * Active TCP allocations (RFC 6062). The control connection outlives
+ * ConnectionBind. Each data lane has its own allocation. Require the
+ * SHA-256 long-term credential mechanism of RFC 8489 on both sockets.
+ */
+#include "git-compat-util.h"
+#include "xfile/transport/xfturn.h"
+#include "xfile/transport/xfrnet.h"
+#include "xfile/transport/xfrelay.h"
+#include <arpa/inet.h>
+#include <netdb.h>
+
+/* In the first base64 sextet of the RFC 8489 nonce cookie. */
+#define USERNAME_ANONYMITY 16
+
+enum {
+	ALLOCATE = 3, REFRESH = 4, CONNECT_PEER = 10, BIND_PEER = 11,
+	USERNAME = 6, ERROR_CODE = 9, LIFETIME = 13, XOR_PEER = 18,
+	REALM = 20, NONCE = 21, XOR_RELAYED = 22, REQUESTED_TRANSPORT = 25,
+	INTEGRITY = 28, ALGORITHM = 29, USERHASH = 30, XOR_MAPPED = 32, CONNECTION_ID = 42,
+	ALGORITHMS = 0x8002
+};
+
+struct allocation {
+	int fd;
+	int64_t renew_at;
+	char user[128], realm[128];
+	unsigned char key[32], nonce[512], algorithms[128], id[4];
+	size_t nonce_len, algorithms_len;
+};
+
+struct message {
+	unsigned char data[2048];
+	size_t len;
+};
+
+static const unsigned char cookie[] = { 0x21, 0x12, 0xa4, 0x42 };
+
+static void put_be16(unsigned char *p, unsigned value)
+{
+	p[0] = value >> 8;
+	p[1] = value;
+}
+
+static int append_attr(struct message *m, unsigned type, const void *value, size_t n)
+{
+	size_t padded = (n + 3) & ~(size_t)3;
+	unsigned char *p = m->data + m->len;
+
+	if (m->len + 4 + padded > sizeof(m->data))
+		return -1;
+	put_be16(p, type);
+	put_be16(p + 2, n);
+	memcpy(p + 4, value, n);
+	memset(p + 4 + n, 0, padded - n);
+	m->len += 4 + padded;
+	return 0;
+}
+
+static int nonce_flags(const unsigned char *nonce, size_t len)
+{
+	static const char alphabet[] =
+		"ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/";
+
+	const char *flags;
+
+	if (len < 9 || memcmp(nonce, "obMatJos2", 9))
+		return 0;
+	if (len < 13)
+		return -1;
+	for (size_t i = 9; i < 13; i++)
+		if (!nonce[i] || !strchr(alphabet, nonce[i]))
+			return -1;
+	flags = strchr(alphabet, nonce[9]);
+	return (int)(flags - alphabet);
+}
+
+static int append_user(struct message *m, const struct allocation *a)
+{
+	if (nonce_flags(a->nonce, a->nonce_len) & USERNAME_ANONYMITY) {
+		unsigned char digest[32];
+		char name[256];
+		int n = xsnprintf(name, sizeof(name), "%s:%s", a->user, a->realm);
+
+		xf_sha256(name, n, digest);
+		return append_attr(m, USERHASH, digest, sizeof(digest));
+	}
+	return append_attr(m, USERNAME, a->user, strlen(a->user));
+}
+
+static int sign_request(struct message *m, const struct allocation *a)
+{
+	static const unsigned char sha256[] = { 0, 2, 0, 0 };
+	unsigned char tag[32];
+
+	if (append_user(m, a) ||
+	    append_attr(m, REALM, a->realm, strlen(a->realm)) ||
+	    append_attr(m, NONCE, a->nonce, a->nonce_len) ||
+	    append_attr(m, ALGORITHMS, a->algorithms, a->algorithms_len) ||
+	    append_attr(m, ALGORITHM, sha256, sizeof(sha256)))
+		return -1;
+	put_be16(m->data + 2, m->len + 36 - 20);
+	xf_hmac(a->key, 32, m->data, m->len, tag);
+	return append_attr(m, INTEGRITY, tag, sizeof(tag));
+}
+
+static int has_sha256(const unsigned char *p, size_t len)
+{
+	int found = 0;
+
+	while (len) {
+		size_t n;
+
+		if (len < 4)
+			return 0;
+		n = (get_be16(p + 2) + 3) & ~3U;
+		if (n > len - 4)
+			return 0;
+		if (get_be16(p) == 2 && !n)
+			found = 1;
+		p += 4 + n;
+		len -= 4 + n;
+	}
+	return found;
+}
+
+/* Do not consume routing attributes beyond MESSAGE-INTEGRITY-SHA256. */
+static int response(struct allocation *a, struct message *m, int method, int challenge)
+{
+	const unsigned char *nonce = NULL, *algorithms = NULL;
+	size_t nonce_len = 0, algorithms_len = 0;
+	int realm = 0, error = 0;
+	int relayed = 0, id = 0, authenticated = 0;
+	uint32_t lifetime = 0;
+	unsigned char tag[32];
+
+	for (size_t i = 20; i < m->len; ) {
+		const unsigned char *v = m->data + i + 4;
+		unsigned type = get_be16(v - 4), n = get_be16(v - 2);
+		size_t padded = (n + 3) & ~3U;
+
+		if (padded > m->len - i - 4)
+			return -1;
+		switch (type) {
+		case ERROR_CODE:
+			if (!challenge || error++ || n < 4 || v[2] != 4 ||
+			    v[3] != challenge - 400)
+				return -1;
+			break;
+		case REALM:
+			if (!challenge || realm++ || n != strlen(a->realm) ||
+			    memcmp(v, a->realm, n))
+				return -1;
+			break;
+		case NONCE:
+			if (!challenge || nonce || !n || n > sizeof(a->nonce) ||
+			    memchr(v, 0, n) || nonce_flags(v, n) < 0)
+				return -1;
+			nonce = v;
+			nonce_len = n;
+			break;
+		case ALGORITHMS:
+			if (!challenge || algorithms || n > sizeof(a->algorithms) ||
+			    !has_sha256(v, n))
+				return -1;
+			algorithms = v;
+			algorithms_len = n;
+			break;
+		case LIFETIME:
+			if (challenge || (method != ALLOCATE && method != REFRESH) ||
+			    lifetime || n != 4 || get_be32(v) < 60)
+				return -1;
+			lifetime = get_be32(v);
+			break;
+		case XOR_RELAYED:
+			if (challenge || method != ALLOCATE || relayed++ || n != 8 || v[1] != 1)
+				return -1;
+			break;
+		case XOR_MAPPED:
+			if (challenge || method != ALLOCATE ||
+			    !((n == 8 && v[1] == 1) || (n == 20 && v[1] == 2)))
+				return -1;
+			break;
+		case CONNECTION_ID:
+			if (challenge || method != CONNECT_PEER || id++ || n != 4)
+				return -1;
+			memcpy(a->id, v, 4);
+			break;
+		case INTEGRITY: {
+			unsigned diff = 0;
+
+			if (challenge == 401 || n != 32)
+				return -1;
+			put_be16(m->data + 2, i + 36 - 20);
+			xf_hmac(a->key, 32, m->data, i, tag);
+			for (size_t j = 0; j < sizeof(tag); j++)
+				diff |= tag[j] ^ v[j];
+			if (diff)
+				return -1;
+			authenticated = 1;
+			break;
+		}
+		default:
+			if (type < 0x8000)
+				return -1;
+		}
+		if (authenticated)
+			break;
+		i += 4 + padded;
+	}
+	if (challenge) {
+		if (!error || !realm || !nonce || !algorithms)
+			return -1;
+		/*
+		 * RFC 8489 permits an unsigned stale-nonce response. It can
+		 * only request a fresh transaction, never authorize a route
+		 * or weaken the previous username protection.
+		 */
+		if (challenge == 438) {
+			int previous = nonce_flags(a->nonce, a->nonce_len);
+			int current = nonce_flags(nonce, nonce_len);
+
+			if ((nonce_len == a->nonce_len && !memcmp(nonce, a->nonce, nonce_len)) ||
+			    (previous & ~current & USERNAME_ANONYMITY))
+				return -1;
+		}
+		memcpy(a->nonce, nonce, nonce_len);
+		a->nonce_len = nonce_len;
+		memcpy(a->algorithms, algorithms, algorithms_len);
+		a->algorithms_len = algorithms_len;
+		return challenge == 438 ? 1 : 0;
+	}
+	if (!authenticated || (method == CONNECT_PEER && !id) ||
+	    (method == ALLOCATE && !relayed))
+		return -1;
+	if (method == ALLOCATE || method == REFRESH) {
+		int64_t now = xp_monotonic_ms();
+
+		if (!lifetime || now < 0)
+			return -1;
+		a->renew_at = now + (int64_t)lifetime * 500;
+	}
+	return 0;
+}
+
+static int transaction(struct allocation *a, int fd, int method, const unsigned char *peer,
+		    int challenge, int64_t deadline)
+{
+	struct message m = { .len = 20 };
+	unsigned char tx[16];
+	int rc;
+	static const unsigned char tcp[] = { 6, 0, 0, 0 };
+
+	put_be16(m.data, method);
+	memcpy(m.data + 4, cookie, 4);
+	if (xf_random(m.data + 8, 12))
+		return -1;
+	memcpy(tx, m.data + 4, 16);
+	if ((method == ALLOCATE && append_attr(&m, REQUESTED_TRANSPORT, tcp, 4)) ||
+	    (method == CONNECT_PEER && append_attr(&m, XOR_PEER, peer, 8)) ||
+	    (method == BIND_PEER && append_attr(&m, CONNECTION_ID, a->id, 4)) ||
+	    (!challenge && sign_request(&m, a)))
+		return -1;
+	put_be16(m.data + 2, m.len - 20);
+	rc = xp_pair_io(fd, m.data, m.len, 1, deadline);
+	if (!rc)
+		rc = xp_pair_io(fd, m.data, 20, 0, deadline);
+	if (rc)
+		return rc;
+	if (memcmp(m.data + 4, tx, 16))
+		return -1;
+	if (get_be16(m.data) == (method | 0x110))
+		challenge = challenge ? 401 : 438;
+	else if (challenge || get_be16(m.data) != (method | 0x100))
+		return -1;
+	m.len = 20 + get_be16(m.data + 2);
+	if (m.len > sizeof(m.data) || (m.len & 3))
+		return -1;
+	rc = xp_pair_io(fd, m.data + 20, m.len - 20, 0, deadline);
+	return rc ? rc : response(a, &m, method, challenge);
+}
+
+static int exchange(struct allocation *a, int fd, int method, const unsigned char *peer,
+		    int challenge, int64_t deadline)
+{
+	int rc = transaction(a, fd, method, peer, challenge, deadline);
+
+	/* At most one stale-nonce retry, sharing the original deadline. */
+	if (rc == 1)
+		rc = transaction(a, fd, method, peer, 0, deadline);
+	return rc;
+}
+
+static int renew(void *lease)
+{
+	struct allocation *a = lease;
+	int64_t now = xp_monotonic_ms();
+
+	if (now < 0)
+		return -1;
+	if (now < a->renew_at)
+		return 0;
+	return exchange(a, a->fd, REFRESH, NULL, 0, now + 5000);
+}
+
+void xt_release(void *lease)
+{
+	struct allocation *a = lease;
+
+	if (!a)
+		return;
+	if (a->fd >= 0)
+		close(a->fd);
+	xf_wipe(a, sizeof(*a));
+	free(a);
+}
+
+/* The second socket must reach the very same server, even when DNS
+ * returned a pool of addresses. Never resolve the peer at the relay. */
+static int data_socket(int control)
+{
+	struct sockaddr_storage address;
+	socklen_t len = sizeof(address);
+	char host[128], port[6], endpoint[160];
+
+	if (getpeername(control, (struct sockaddr *)&address, &len) ||
+	    getnameinfo((struct sockaddr *)&address, len, host, sizeof(host),
+			port, sizeof(port), NI_NUMERICHOST | NI_NUMERICSERV))
+		return -1;
+	xsnprintf(endpoint, sizeof(endpoint),
+		  address.ss_family == AF_INET ? "tcp:%s:%s" : "tcp:[%s]:%s", host, port);
+	return xp_socket_open(endpoint, 0);
+}
+
+int xt_session(struct xp_session *s, const struct xp_profile *p,
+	       const struct xp_node *node, const struct xp_device_key *sk)
+{
+	char endpoint[XP_ENDPOINT + 4], host[256], port[6];
+	unsigned char peer[8] = { 0, 1 };
+	struct allocation *a;
+	int64_t now = xp_monotonic_ms(), end = now + 15000;
+	int fd = -1, rc = 5;
+
+	if (now < 0 || xp_endpoint(node->endpoint, host, sizeof(host), port) ||
+	    inet_pton(AF_INET, host, peer + 4) != 1 ||
+	    !peer[4] || peer[4] >= 224)
+		return 5;
+	put_be16(peer + 2, strtoul(port, NULL, 10) ^ get_be16(cookie));
+	for (size_t i = 0; i < 4; i++)
+		peer[i + 4] ^= cookie[i];
+	CALLOC_ARRAY(a, 1);
+	a->fd = -1;
+	if (xp_turn_key(p->turn, a->user, a->realm, a->key)) {
+		error("XFile requires private TURN credentials for the configured server");
+		rc = 4;
+		goto fail;
+	}
+	xsnprintf(endpoint, sizeof(endpoint), "tcp:%s", p->turn);
+	a->fd = xp_socket_open(endpoint, 0);
+	if (a->fd < 0 ||
+	    exchange(a, a->fd, ALLOCATE, NULL, 1, end) ||
+	    exchange(a, a->fd, ALLOCATE, NULL, 0, end) ||
+	    exchange(a, a->fd, CONNECT_PEER, peer, 0, end))
+		goto fail;
+	fd = data_socket(a->fd);
+	if (fd < 0 || exchange(a, fd, BIND_PEER, NULL, 0, end))
+		goto fail;
+	rc = xp_device_handshake(s, fd, 1, sk, node->pub, p->workspace, 0);
+	if (rc)
+		goto fail;
+	s->lease = a;
+	s->renew = renew;
+	return 0;
+fail:
+	if (fd >= 0)
+		close(fd);
+	xt_release(a);
+	return rc;
+}
diff --git a/xfile/transport/xfturn.h b/xfile/transport/xfturn.h
new file mode 100644
index 0000000000000000000000000000000000000000..678843693a37904ed84312c091dc1dfb08a03518
--- /dev/null
+++ b/xfile/transport/xfturn.h
@@ -0,0 +1,14 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+#ifndef XFILE_TURN_H
+#define XFILE_TURN_H
+
+struct xp_session;
+struct xp_profile;
+struct xp_node;
+struct xp_device_key;
+
+int xt_session(struct xp_session *, const struct xp_profile *,
+	       const struct xp_node *, const struct xp_device_key *);
+void xt_release(void *lease);
+
+#endif
diff --git a/xfile/vault/apply.c b/xfile/vault/apply.c
new file mode 100644
index 0000000000000000000000000000000000000000..5a303cdd59a85f29435ad1e1cbc0d1f61f777410
--- /dev/null
+++ b/xfile/vault/apply.c
@@ -0,0 +1,406 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+/* Authenticated reception and same-filesystem worktree transactions. */
+#include "xfile/core/posix-dir.h"
+#include "xfile/crypto/xfcrypto.h"
+#include "xfile/protect/validate.h"
+#include "xfile/vault/transaction-internal.h"
+#ifdef __linux__
+# include <sys/syscall.h>
+#endif
+#ifdef __APPLE__
+# include <sys/attr.h>
+#endif
+
+/* Atomic exchange requires matching volumes. Check the closest existing
+ * parent, including mounts below the checkout, before requesting the body. */
+int xv_can_apply(const struct xv_ctx *c, const char *path)
+{
+	struct stat store, dest;
+	char buf[XV_PATH], *p, *next;
+	int fd, rc = 0;
+	if (!xfile_path_ok(path) || stat(c->storage->path, &store))
+		return 7;
+	fd = open(c->storage->root, DIRFLAGS);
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
+/* Only deletes private staging data or a previously verified demoted version. */
+int xv_remove_tree(int parent, const char *name, unsigned depth)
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
+		rc = xv_remove_tree(fd, e->d_name, depth + 1);
+		if (rc)
+			break;
+	}
+	closedir(d);
+	return rc ? rc : (unlinkat(parent, name, AT_REMOVEDIR) ? 7 : 0);
+}
+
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
+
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
+		if (write_in_full(out, buf, (size_t)n) < 0)
+			return 7;
+	}
+}
+
+static int current_matches(int parent, const char *leaf, struct record *r, const unsigned char want[32])
+{
+	unsigned char hash[32];
+	char kind;
+	uint64_t bytes;
+	int rc = xv_snapshot(parent, leaf, r, -1, hash, &kind, &bytes);
+	return rc ? rc : (memcmp(want, hash, 32) ? 3 : 0);
+}
+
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
+	    !xfile_path_ok(item->path) || item->bytes > XV_MAX_TREE || !item->epoch ||
+	    (item->kind != 'f' && item->kind != 'd') || (!sealed && !guard))
+		return 2;
+	if (xv_timed_out(item->expires))
+		return 5;
+	rc = xv_enter(&l, c, 1);
+	if (rc)
+		return rc;
+	if (c->transfer) {
+		unsigned char generation[16];
+		rc = xv_transfer_generation(&l, generation, 0);
+		if (!rc && memcmp(generation, c->transfer->generation, 16))
+			rc = 5;
+		if (rc)
+			goto out;
+	}
+	rc = xv_lookup(&l, item->path, &old, &found);
+	if (rc)
+		goto out;
+	xv_objname(meta, 'm', item->share);
+	if (require_existing && (!found || !old.item.received || old.item.epoch != item->epoch ||
+				 memcmp(old.item.version, item->version, 16) || old.item.bytes != item->bytes ||
+				 old.item.kind != item->kind || old.item.expires != item->expires ||
+				 memcmp(old.owner, owner, 32) || memcmp(old.item.share, item->share, 16) ||
+				 xv_timed_out(old.item.expires))) {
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
+		if ((old.item.epoch == item->epoch &&
+		     (!same || item->expires != old.item.expires)) ||
+		    (same && (item->bytes != old.item.bytes ||
+			      item->kind != old.item.kind ||
+			      memcmp(item->digest, old.digest, 32) ||
+			      (key && memcmp(key, old.key, 32))))) {
+			rc = 6;
+			goto out;
+		}
+		r = old;
+	} else {
+		rc = xv_get_record(&l, meta, &existing);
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
+	xv_objname(obj, 'v', item->version);
+	xv_objname(pending, 'p', item->share);
+	xv_objname(journal, 'j', item->share);
+	if (xv_new_name(spool, 't') || xv_new_name(tree, 's')) {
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
+			int wt = open(c->storage->root, DIRFLAGS);
+			int dir = wt < 0 ? -1 : xv_parent_at(wt, item->path, 0, leaf);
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
+	rc = xv_extract(fd, &r, (sealed || ready) ? -1 : l.dir, tree);
+	if (rc)
+		goto out;
+	if (memcmp(r.digest, item->digest, 32) || (same && memcmp(r.digest, old.digest, 32))) {
+		rc = 6;
+		goto out;
+	}
+	if (xv_timed_out(item->expires)) {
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
+		root = open(c->storage->root, DIRFLAGS);
+		if (root < 0 || (parent = xv_parent_at(root, item->path, 1, leaf)) < 0) {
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
+		if (xv_timed_out(r.item.expires)) {
+			rc = 5;
+			goto out;
+		}
+		if (!has || memcmp(old.applied, r.digest, 32)) {
+			rc = xv_put_named(&l, &r, 'j');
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
+	rc = xv_put_record(&l, &r);
+	if (!rc) {
+		if (swapped)
+			rc = xv_remove_tree(l.dir, pending, 0);
+		if (!rc && journaled && (unlinkat(l.dir, journal, 0) || fsync(l.dir)))
+			rc = 7;
+		if (found && !same) {
+			xv_objname(oldobj, 'v', old.item.version);
+			if (unlinkat(l.dir, oldobj, 0) && errno != ENOENT)
+				rc = 7;
+		}
+	}
+out:
+	if (guard_held && c->transfer && c->transfer->release_guard)
+		c->transfer->release_guard(data);
+	if (stage_safe && tree[0] && xv_remove_tree(l.dir, tree, 0) && !rc)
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
+	xv_leave(&l);
+	xf_wipe(&old, sizeof(old));
+	xf_wipe(&r, sizeof(r));
+	return rc;
+}
+
+int xv_receive(const struct xv_ctx *c, const unsigned char owner[32], const struct xv_item *i,
+	       const unsigned char key[32], int input_fd, int sealed, xv_guard guard, void *data)
+{
+	return receive_impl(c, owner, i, key, input_fd, sealed, guard, data, 0);
+}
+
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
diff --git a/xfile/vault/gc.c b/xfile/vault/gc.c
new file mode 100644
index 0000000000000000000000000000000000000000..67c9d66048d17120691689c86aa96176ea97afb9
--- /dev/null
+++ b/xfile/vault/gc.c
@@ -0,0 +1,118 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+#include "xfile/core/posix-dir.h"
+#include "xfile/vault/transaction-internal.h"
+
+struct refs {
+	unsigned char (*v)[16];
+	size_t n, cap;
+};
+static int ref_record(struct locked *l, const char *name, struct record *r, void *arg)
+{
+	struct refs *refs = arg;
+	(void)l;
+	(void)name;
+	if (xv_timed_out(r->item.expires))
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
+
+static int id_cmp(const void *a, const void *b)
+{
+	return memcmp(a, b, 16);
+}
+
+static int expire_blob(struct locked *l, const char *unused, struct record *r, void *arg)
+{
+	struct refs *refs = arg;
+	char obj[36];
+	struct stat st;
+	unsigned char absent[32] = { 0 };
+	int rc, removed;
+	(void)unused;
+	if (!xv_timed_out(r->item.expires) ||
+	    (refs->n && bsearch(r->item.version, refs->v, refs->n, 16, id_cmp)))
+		return 0;
+	xv_objname(obj, 'v', r->item.version);
+	if (fstatat(l->dir, obj, &st, AT_SYMLINK_NOFOLLOW))
+		return errno == ENOENT ? 0 : 7;
+	rc = xv_audit_begin(l, r, "expire-gc", 'G', XV_AUDIT_REMOVED, absent);
+	if (rc)
+		return rc;
+	removed = unlinkat(l->dir, obj, 0) || fsync(l->dir);
+	rc = xv_audit_replay(l);
+	return rc ? rc : (removed ? 7 : 0);
+}
+
+int xv_gc(const struct xv_ctx *c)
+{
+	struct locked l;
+	struct refs refs = { NULL, 0, 0 };
+	DIR *d = NULL;
+	struct dirent *e;
+	int fd, rc = xv_enter(&l, c, 1);
+	if (rc)
+		return rc;
+	rc = xv_records(&l, ref_record, &refs);
+	if (rc)
+		goto out;
+	QSORT(refs.v, refs.n, id_cmp);
+	rc = xv_records(&l, expire_blob, &refs);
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
+		if (xv_valid_name(name, 'v')) {
+			unsigned i;
+			unsigned char id[16];
+			for (i = 0; i < 16; i++) {
+				unsigned char a = name[2 + i * 2], b = name[3 + i * 2];
+				id[i] = (unsigned char)(((a <= '9' ? a - '0' : a - 'a' + 10) << 4) | (b <= '9' ? b - '0' : b - 'a' + 10));
+			}
+			if (refs.n && bsearch(id, refs.v, refs.n, 16, id_cmp))
+				continue;
+		} else if (!xv_valid_name(name, 't') && !xv_valid_name(name, 's'))
+			continue;
+		rc = xv_remove_tree(l.dir, name, 0);
+		if (rc)
+			break;
+	}
+	if (!rc && fsync(l.dir))
+		rc = 7;
+out:
+	if (d)
+		closedir(d);
+	free(refs.v);
+	xv_leave(&l);
+	return rc;
+}
diff --git a/xfile/vault/parts.c b/xfile/vault/parts.c
new file mode 100644
index 0000000000000000000000000000000000000000..a7dd9159375cc00e0afde43b800e73a330bfae8a
--- /dev/null
+++ b/xfile/vault/parts.c
@@ -0,0 +1,140 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+#include "xfile/core/posix-dir.h"
+#include "xfile/vault/parts.h"
+#include "xfile/vault/vault-internal.h"
+#include "xfile/crypto/xfcrypto.h"
+#include <sys/stat.h>
+#include <sys/file.h>
+#include <dirent.h>
+#include <errno.h>
+#include <fcntl.h>
+#include <inttypes.h>
+#include <stdio.h>
+#include <stdlib.h>
+#include <string.h>
+#include <time.h>
+#include <unistd.h>
+
+static int private_dir(int fd)
+{
+	struct stat sb;
+	return fd >= 0 && !fstat(fd, &sb) && S_ISDIR(sb.st_mode) &&
+	       sb.st_uid == geteuid() && !(sb.st_mode & 077);
+}
+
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
+
+int xv_gc_parts(const struct xv_ctx *ctx, int discard_all)
+{
+	int root = open(ctx->storage->path, O_DIRECTORY | O_RDONLY | O_NOFOLLOW | O_CLOEXEC);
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
+
+int xv_part_open(struct xv_partial *part, const struct xv_ctx *ctx,
+		 const unsigned char marker[XV_PART_MARKER], uint64_t expires)
+{
+	unsigned char digest[32];
+	char mapname[87], hex[65];
+	size_t i;
+	struct stat sb, named;
+	int root;
+	part->fd = part->dir = -1;
+	root = open(ctx->storage->path, O_RDONLY | O_DIRECTORY | O_NOFOLLOW | O_CLOEXEC);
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
+	xf_hmac(ctx->storage->wrap, 32, marker, XV_PART_MARKER, digest);
+	for (i = 0; i < sizeof(digest); i++)
+		snprintf(hex + 2 * i, 3, "%02x", digest[i]);
+	snprintf(part->name, sizeof(part->name), "%016" PRIx64 "-%s.part", expires, hex);
+	part->fd = openat(part->dir, part->name, O_CREAT | O_RDWR | O_NOFOLLOW | O_CLOEXEC | O_NONBLOCK, 0600);
+	if (part->fd < 0 || fstat(part->fd, &sb) || !S_ISREG(sb.st_mode) || sb.st_nlink != 1 ||
+	    sb.st_uid != geteuid() || (sb.st_mode & 077))
+		return 7;
+	if (flock(part->fd, LOCK_EX | LOCK_NB))
+		return 3;
+	if (fstatat(part->dir, part->name, &named, AT_SYMLINK_NOFOLLOW) ||
+	    named.st_ino != sb.st_ino || named.st_dev != sb.st_dev)
+		return 3;
+	/* Keep the authenticated v1 bitmap name and derive only its key. */
+	memcpy(mapname, part->name, 81);
+	memcpy(mapname + 81, ".bits", 6);
+	xf_hmac(ctx->storage->wrap, 32, mapname, strlen(mapname), part->map_key);
+	return 0;
+}
+
+void xv_part_close(struct xv_partial *p, int discard)
+{
+	xf_wipe(p->map_key, sizeof(p->map_key));
+	if (p->fd >= 0) {
+		if (discard)
+			unlinkat(p->dir, p->name, 0);
+		close(p->fd);
+	}
+	if (p->dir >= 0)
+		close(p->dir);
+}
diff --git a/xfile/vault/parts.h b/xfile/vault/parts.h
new file mode 100644
index 0000000000000000000000000000000000000000..ac0ccf889baa142286de89cb2864e4d50d092a6e
--- /dev/null
+++ b/xfile/vault/parts.h
@@ -0,0 +1,13 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+#ifndef XFILE_PARTS_H
+#define XFILE_PARTS_H
+
+#include "xfile/vault/stream.h"
+
+struct xv_ctx;
+/* Close even on failure. Only discard a successfully locked partial. */
+int xv_part_open(struct xv_partial *part, const struct xv_ctx *ctx,
+		 const unsigned char marker[XV_PART_MARKER], uint64_t expires);
+int xv_gc_parts(const struct xv_ctx *ctx, int discard_all);
+
+#endif
diff --git a/xfile/vault/recovery.c b/xfile/vault/recovery.c
new file mode 100644
index 0000000000000000000000000000000000000000..b16e6deeb05ffe44fd4d7005b2f4d9aa0047ae6c
--- /dev/null
+++ b/xfile/vault/recovery.c
@@ -0,0 +1,161 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+#include "xfile/core/posix-dir.h"
+#include "xfile/vault/transaction-internal.h"
+#include "xfile/crypto/xfcrypto.h"
+
+/*
+ * The live record may be the predecessor or the already committed
+ * revision. A stale journal must never roll back a newer subscription
+ * or replace a local publication, even when the worktree bytes match.
+ */
+static int check_intent(struct locked *l, const struct record *intent)
+{
+	struct record live;
+	char name[36];
+	int rc;
+
+	if (!intent->item.received || !intent->item.epoch ||
+	    intent->n || intent->nvia)
+		return 6;
+	xv_objname(name, 'm', intent->item.share);
+	rc = xv_get_record(l, name, &live);
+	if (rc == 5)
+		return intent->has_applied ? 3 : 0;
+	if (!rc && (!live.item.received ||
+		    strcmp(live.item.path, intent->item.path) ||
+		    memcmp(live.owner, intent->owner, sizeof(live.owner)) ||
+		    live.item.epoch > intent->item.epoch))
+		rc = 3;
+	if (!rc && live.item.epoch == intent->item.epoch &&
+	    (memcmp(live.item.version, intent->item.version, 16) ||
+	     memcmp(live.digest, intent->digest, 32) ||
+	     memcmp(live.key, intent->key, 32) ||
+	     live.item.kind != intent->item.kind ||
+	     live.item.bytes != intent->item.bytes ||
+	     live.item.expires != intent->item.expires))
+		rc = 6;
+	xf_wipe(&live, sizeof(live));
+	return rc;
+}
+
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
+	rc = xv_get_record(l, journal, &r);
+	if (!rc)
+		rc = check_intent(l, &r);
+	if (rc)
+		goto out;
+	xv_objname(pending, 'p', r.item.share);
+	root = open(l->ctx->storage->root, DIRFLAGS);
+	if (root < 0) {
+		rc = 7;
+		goto out;
+	}
+	parent = xv_parent_at(root, r.item.path, 0, leaf);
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
+		rc = xv_snapshot(parent, leaf, &r, -1, work_hash, &kind, &bytes);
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
+		rc = xv_snapshot(l->dir, pending, &r, -1, stage_hash, &kind, &bytes);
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
+		/* The previous process may have died immediately after rename. */
+		if (fsync(parent) || fsync(l->dir)) {
+			rc = 7;
+			goto out;
+		}
+		memcpy(r.applied, r.digest, 32);
+		r.has_applied = 1;
+		rc = xv_put_record(l, &r);
+		if (rc)
+			goto out;
+	}
+	if (has_stage) {
+		rc = xv_remove_tree(l->dir, pending, 0);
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
+
+int xv_recover_pending(struct locked *l)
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
+		if (xv_valid_name(e->d_name, 'j')) {
+			rc = recover_one(l, e->d_name);
+			if (rc)
+				break;
+		}
+	}
+	closedir(d);
+	return rc;
+}
diff --git a/xfile/vault/snapshot.c b/xfile/vault/snapshot.c
new file mode 100644
index 0000000000000000000000000000000000000000..e07fa40aee17f110512bc6676cf352744ce7af6a
--- /dev/null
+++ b/xfile/vault/snapshot.c
@@ -0,0 +1,677 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+#include "xfile/core/posix-dir.h"
+#include "xfile/vault/transaction-internal.h"
+#include "xfile/crypto/xfcrypto.h"
+#include "xfile/protect/validate.h"
+#include "xfile/protect/xfunicode.h"
+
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
+/* Paths have already passed xfile_path_ok: no quote, backslash or control code.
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
+	put_be64(ad + 34, s->seq);
+	put_be32(ad + 42, n);
+	memcpy(ad + 46, "XFO1", 4);
+	memset(nonce, 0, 4);
+	put_be64(nonce + 4, s->seq++);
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
+		put_be32(h + 1, (uint32_t)(10 + bytes));
+		xf_sha256_update(&s->sha, h, 5);
+		xf_sha256_update(&s->sha, s->buf, 10);
+		xf_sha256_update(&s->sha, normalized, bytes);
+	} else {
+		put_be32(h + 1, n);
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
+	put_be32(h + 1, n);
+	frame_params(s, type, n, ad, nonce);
+	if (xf_seal(type == 'B' ? s->dk : s->mk, nonce, ad, sizeof(ad), s->buf, n, s->buf, tag))
+		return 7;
+	if (type == 'B')
+		cipher_digest(s->buf, n, tag, s->cipher);
+	if (write_in_full(s->fd, h, 5) < 0 || write_in_full(s->fd, s->buf, n) < 0 || write_in_full(s->fd, tag, 16) < 0)
+		return 7;
+	return 0;
+}
+static int take_frame(struct stream *s, unsigned char *type, uint32_t *n)
+{
+	unsigned char h[5], ad[50], nonce[12], tag[16];
+	if (read_in_full(s->fd, h, 5) != 5)
+		return 6;
+	*type = h[0];
+	*n = get_be32(h + 1);
+	if (*n > XV_CHUNK || (*type == 'E' && (*n < 10 || *n >= 10 + XV_PATH)) ||
+	    (*type == 'Z' && *n != 32) || (*type != 'E' && *type != 'M' && *type != 'Z' && *type != 'B'))
+		return 6;
+	frame_params(s, *type, *n, ad, nonce);
+	if (read_in_full(s->fd, s->buf, *n) != (ssize_t)*n || read_in_full(s->fd, tag, 16) != 16)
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
+	put_be64(s->buf + 2, size);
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
+			if (read_in_full(fd, s->buf, block) != (ssize_t)block) {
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
+		if (!xv_at_eof(fd)) {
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
+int xv_snapshot(int parent, const char *leaf, struct record *r, int fd, unsigned char digest[32], char *kind, uint64_t *bytes)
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
+	if (!xfile_path_ok(path))
+		return 2;
+	root = open(c->storage->root, DIRFLAGS);
+	if (root < 0)
+		return 7;
+	parent = xv_parent_at(root, path, 0, leaf);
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
+int xv_extract(int fd, struct record *r, int stage, const char *name)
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
+			if (current >= 0 && write_in_full(current, s.buf, n) < 0) {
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
+			if (memcmp(s.buf, r->digest, 32) || !xv_at_eof(fd) || !nm || s.bytes != r->item.bytes)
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
+		remaining = get_be64(s.buf + 2);
+		if ((kind != 'd' && kind != 'f') || mode > 1 || (kind == 'd' && (remaining || mode)) ||
+		    remaining > XV_MAX_FILE || s.bytes > XV_MAX_TREE - remaining || memchr(path, 0, (size_t)size) ||
+		    (nm ? (!xfile_path_ok(path) || r->item.kind != 'd') : (*path || kind != r->item.kind)) ||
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
+			parent = xv_parent_at(tree, path, 0, leaf);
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
diff --git a/xfile/vault/stream.c b/xfile/vault/stream.c
new file mode 100644
index 0000000000000000000000000000000000000000..f5609b42e271ed6ad39fee2c03eacd0b68112830
--- /dev/null
+++ b/xfile/vault/stream.c
@@ -0,0 +1,180 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+#include "git-compat-util.h"
+#include "xfile/vault/xfvault.h"
+#include "xfile/vault/stream.h"
+#include "xfile/vault/parts.h"
+
+struct xv_stream *xvs_bind(const struct xv_stream *listener, const unsigned char peer[32])
+{
+	struct xv_stream *s;
+
+	if (listener->mode != XV_SERVE || listener->recipient || !peer ||
+	    (!!listener->scope.offers != !!listener->scope.count) ||
+	    (listener->scope.peer && memcmp(listener->scope.peer, peer, 32)))
+		return NULL;
+
+	ALLOC_ARRAY(s, 1);
+	*s = *listener;
+	s->recipient = peer;
+	if (s->scope.offers) {
+		s->scope.peer = peer;
+		s->view.link = &s->scope;
+	}
+	return s;
+}
+
+void xvs_unbind(struct xv_stream *s)
+{
+	free(s);
+}
+
+int xvs_scoped(const struct xv_stream *s)
+{
+	return !!s->view.link;
+}
+
+const struct xv_item *xvs_report_item(const struct xv_stream *s,
+				      const unsigned char share[16],
+				      const unsigned char version[16], uint64_t epoch)
+{
+	if (!xvs_scoped(s) || s->mode != XV_SERVE || !s->recipient ||
+	    xvs_allowed(s, s->recipient, share, version, epoch))
+		return NULL;
+	for (size_t i = 0; i < s->scope.count; i++) {
+		const struct xv_item *item = s->scope.offers + i;
+
+		if (item->epoch == epoch && !memcmp(item->share, share, 16) &&
+		    !memcmp(item->version, version, 16))
+			return item;
+	}
+	return NULL;
+}
+
+int xvs_matches_root(const struct xv_stream *s, const char *root)
+{
+	return xv_matches_root(&s->view, root);
+}
+
+int xvs_check_publication(const struct xv_stream *s, const struct xv_item *items, size_t nr)
+{
+	if (s->mode != XV_SERVE || items != s->scope.offers || nr != s->scope.count)
+		return 5;
+	return xv_check_publication(&s->view, items, nr);
+}
+
+static int bound_to(const struct xv_stream *s, const unsigned char peer[32])
+{
+	return peer && s->recipient && !memcmp(peer, s->recipient, 32);
+}
+
+struct subscription {
+	xv_cb fn;
+	void *data;
+};
+
+static int subscription_only(const struct xv_item *item, void *data)
+{
+	struct subscription *sub = data;
+
+	return item->received ? sub->fn(item, sub->data) : 0;
+}
+
+int xvs_list(const struct xv_stream *s, const unsigned char *peer, xv_cb fn, void *data)
+{
+	struct subscription sub = { fn, data };
+
+	if (peer)
+		return bound_to(s, peer) ? xv_list(&s->view, peer, fn, data) : 5;
+	if (xvs_scoped(s) || (s->mode == XV_SERVE && !s->recipient))
+		return 5;
+	return xv_list(&s->view, NULL, subscription_only, &sub);
+}
+
+int xvs_permit(const struct xv_stream *s, const unsigned char delegate[32],
+	       const unsigned char recipient[32], const unsigned char share[16],
+	       const unsigned char version[16], uint64_t epoch, uint64_t *expires)
+{
+	if (xvs_scoped(s) || (!bound_to(s, delegate) && !bound_to(s, recipient)))
+		return 5;
+	return xv_permit(&s->view, delegate, recipient, share, version, epoch, expires);
+}
+
+int xvs_digest(const struct xv_stream *s, const unsigned char peer[32],
+	       const unsigned char share[16], const unsigned char version[16], uint64_t epoch,
+	       unsigned char digest[32])
+{
+	if (!bound_to(s, peer))
+		return 5;
+	return xv_digest(&s->view, peer, share, version, epoch, digest);
+}
+
+int xvs_allowed(const struct xv_stream *s, const unsigned char peer[32],
+		const unsigned char share[16], const unsigned char version[16], uint64_t epoch)
+{
+	if (!bound_to(s, peer))
+		return 5;
+	return xv_allowed(&s->view, peer, share, version, epoch);
+}
+
+int xvs_export(const struct xv_stream *s, const unsigned char peer[32],
+	       const unsigned char share[16], const unsigned char version[16], uint64_t epoch,
+	       int *fd, unsigned char key[32])
+{
+	if (!bound_to(s, peer))
+		return 5;
+	return xv_export(&s->view, peer, share, version, epoch, fd, key);
+}
+
+int xvs_cached(const struct xv_stream *s, const unsigned char owner[32],
+	       const unsigned char share[16], const unsigned char version[16], uint64_t epoch,
+	       int *fd, unsigned char key[32])
+{
+	if (s->mode != XV_FETCH && (!s->recipient || xvs_scoped(s) || key))
+		return 5;
+	return xv_cached(&s->view, owner, share, version, epoch, fd, key);
+}
+
+int xvs_forget(const struct xv_stream *s, const unsigned char owner[32],
+	       const unsigned char share[16], const unsigned char version[16], uint64_t epoch)
+{
+	if (s->mode == XV_SERVE)
+		return 5;
+	return xv_forget(&s->view, owner, share, version, epoch);
+}
+
+int xvs_can_apply(const struct xv_stream *s, const char *path)
+{
+	if (s->mode != XV_FETCH)
+		return 5;
+	return xv_can_apply(&s->view, path);
+}
+
+int xvs_part_open(struct xv_partial *part, const struct xv_stream *s,
+		  const unsigned char marker[XV_PART_MARKER], uint64_t expires)
+{
+	if (s->mode != XV_FETCH)
+		return 5;
+	return xv_part_open(part, &s->view, marker, expires);
+}
+
+int xvs_apply_cached(const struct xv_stream *s, const struct xv_item *item)
+{
+	if (s->mode != XV_FETCH || !s->view.transfer || !s->guard)
+		return 5;
+	return xv_apply_cached(&s->view, item, s->sealed, s->guard, s->guard_data);
+}
+
+int xvs_restore_mode(const struct xv_stream *s, const struct xv_item *item)
+{
+	if (s->mode != XV_FETCH || !s->view.transfer || !s->guard)
+		return 5;
+	return xv_restore_mode(&s->view, item, s->sealed, s->guard, s->guard_data);
+}
+
+int xvs_receive(const struct xv_stream *s, const unsigned char owner[32],
+		const struct xv_item *item, const unsigned char key[32], int fd)
+{
+	if (s->mode != XV_FETCH || !s->view.transfer || !s->guard)
+		return 5;
+	return xv_receive(&s->view, owner, item, key, fd, s->sealed, s->guard, s->guard_data);
+}
diff --git a/xfile/vault/stream.h b/xfile/vault/stream.h
new file mode 100644
index 0000000000000000000000000000000000000000..83d91e30fa588aa5e864b260ebf1d7df531b61c0
--- /dev/null
+++ b/xfile/vault/stream.h
@@ -0,0 +1,59 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+#ifndef XFILE_STREAM_H
+#define XFILE_STREAM_H
+
+#include "xfile/core/item.h"
+
+struct xv_stream;
+
+#define XV_PART_MARKER (16 + 32 + 32 + 16 + 16 + 8 + 1 + 32)
+
+struct xv_partial {
+	int dir, fd;
+	char name[88];
+	unsigned char map_key[32];
+};
+
+/* Bind a listener to an authenticated peer. Release each successful bind. */
+struct xv_stream *xvs_bind(const struct xv_stream *, const unsigned char peer[32]);
+void xvs_unbind(struct xv_stream *);
+int xvs_scoped(const struct xv_stream *);
+/* Borrow the local name only for a live offer bound to this peer. */
+const struct xv_item *xvs_report_item(const struct xv_stream *,
+				      const unsigned char share[16],
+				      const unsigned char version[16], uint64_t epoch);
+int xvs_matches_root(const struct xv_stream *, const char *root);
+int xvs_check_publication(const struct xv_stream *, const struct xv_item *, size_t);
+
+/* A NULL recipient enumerates subscriptions only. */
+int xvs_list(const struct xv_stream *, const unsigned char *recipient, xv_cb, void *);
+int xvs_permit(const struct xv_stream *s, const unsigned char delegate[32],
+	       const unsigned char recipient[32], const unsigned char share[16],
+	       const unsigned char version[16], uint64_t epoch, uint64_t *expires);
+int xvs_digest(const struct xv_stream *s, const unsigned char peer[32],
+	       const unsigned char share[16], const unsigned char version[16], uint64_t epoch,
+	       unsigned char digest[32]);
+int xvs_allowed(const struct xv_stream *s, const unsigned char peer[32],
+		const unsigned char share[16], const unsigned char version[16], uint64_t epoch);
+int xvs_export(const struct xv_stream *s, const unsigned char peer[32],
+	       const unsigned char share[16], const unsigned char version[16], uint64_t epoch,
+	       int *fd, unsigned char key[32]);
+int xvs_cached(const struct xv_stream *s, const unsigned char owner[32],
+	       const unsigned char share[16], const unsigned char version[16], uint64_t epoch,
+	       int *fd, unsigned char key[32]);
+
+/* Inventory refreshes may invalidate a withdrawn subscription. */
+int xvs_forget(const struct xv_stream *s, const unsigned char owner[32],
+	       const unsigned char share[16], const unsigned char version[16], uint64_t epoch);
+
+/* Only fetch streams can write. Core has already fixed the apply policy. */
+int xvs_can_apply(const struct xv_stream *s, const char *path);
+int xvs_part_open(struct xv_partial *part, const struct xv_stream *s,
+		  const unsigned char marker[XV_PART_MARKER], uint64_t expires);
+void xv_part_close(struct xv_partial *part, int discard);
+int xvs_apply_cached(const struct xv_stream *s, const struct xv_item *item);
+int xvs_restore_mode(const struct xv_stream *s, const struct xv_item *item);
+int xvs_receive(const struct xv_stream *s, const unsigned char owner[32],
+		const struct xv_item *item, const unsigned char key[32], int fd);
+
+#endif
diff --git a/xfile/vault/transaction-internal.h b/xfile/vault/transaction-internal.h
new file mode 100644
index 0000000000000000000000000000000000000000..654730aff7464a3f4efb7ef0672fb79ea40052cd
--- /dev/null
+++ b/xfile/vault/transaction-internal.h
@@ -0,0 +1,62 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+#ifndef XFILE_TRANSACTION_INTERNAL_H
+#define XFILE_TRANSACTION_INTERNAL_H
+
+#include "wrapper.h"
+#include "xfile/vault/vault-internal.h"
+
+#define XV_CHUNK	(4U * 1024U * 1024U)
+#define XV_MAX_FILE	((uint64_t)64 << 30)
+#define XV_MAX_TREE	((uint64_t)100 << 30)
+#define XV_MAX_ITEMS	100000U
+#define XV_MAX_MANIFEST (16U << 20)
+#define FILEFLAGS	(O_RDONLY | O_NOFOLLOW | O_NONBLOCK | O_CLOEXEC)
+#define DIRFLAGS (O_RDONLY | O_DIRECTORY | O_NOFOLLOW | O_CLOEXEC)
+
+/*
+ * Private to Vault transactions. A successful xv_enter()
+ * borrows the context and must be paired with xv_leave(). Recovery
+ * runs inside the exclusive lock and must not re-enter the store.
+ * Records contain keys; callers wipe owned copies before returning.
+ */
+struct record {
+	struct xv_item item;
+	unsigned char owner[32], key[32], digest[32], applied[32], acl[XV_ACL][32], via[XV_ACL][32];
+	unsigned n, nvia, has_applied, link_default;
+};
+struct locked {
+	int dir, lock;
+	const struct xv_ctx *ctx;
+};
+
+typedef int (*walk_record)(struct locked *, const char *, struct record *, void *);
+int xv_enter(struct locked *l, const struct xv_ctx *c, int write_lock);
+void xv_leave(struct locked *l);
+int xv_lookup(struct locked *l, const char *path, struct record *r, int *found);
+int xv_transfer_generation(struct locked *l, unsigned char out[16], int renew);
+int xv_new_name(char name[36], char type);
+int xv_put_named(struct locked *l, const struct record *r, char type);
+int xv_get_record(struct locked *l, const char *name, struct record *r);
+int xv_put_record(struct locked *l, const struct record *r);
+void xv_objname(char name[36], char type, const unsigned char id[16]);
+int xv_valid_name(const char *s, char type);
+int xv_records(struct locked *l, walk_record fn, void *arg);
+int xv_timed_out(uint64_t expires);
+int xv_audit_begin(struct locked *l, const struct record *r, const char *operation,
+		       unsigned char mode, unsigned changes, const unsigned char desired[32]);
+int xv_audit_replay(struct locked *l);
+int xv_parent_at(int root, const char *path, int create, char leaf[256]);
+int xv_snapshot(int parent, const char *leaf, struct record *r, int fd,
+		unsigned char digest[32], char *kind, uint64_t *bytes);
+int xv_extract(int fd, struct record *r, int stage, const char *name);
+int xv_remove_tree(int parent, const char *name, unsigned depth);
+int xv_recover_pending(struct locked *l);
+
+static inline int xv_at_eof(int fd)
+{
+	char byte;
+
+	return read_in_full(fd, &byte, 1) == 0;
+}
+
+#endif
diff --git a/xfile/vault/transfer.h b/xfile/vault/transfer.h
new file mode 100644
index 0000000000000000000000000000000000000000..2b357a2311b753e1e41f89100fe837a484419d34
--- /dev/null
+++ b/xfile/vault/transfer.h
@@ -0,0 +1,53 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+#ifndef XFILE_TRANSFER_H
+#define XFILE_TRANSFER_H
+
+#include <stddef.h>
+#include "xfile/core/item.h"
+
+struct xv_transfer;
+struct xv_link_grant {
+	const unsigned char *peer;
+	const unsigned char *file_recipient; /* Required for any single-file grant. */
+	const struct xv_item *offers;
+	size_t count;
+};
+/* Session views borrow opaque storage. Copies never duplicate the wrap key. */
+struct xv_store;
+struct xv_ctx {
+	const struct xv_store *storage;
+	struct xv_transfer *transfer;
+	const struct xv_link_grant *link; /* Session-scoped, never serialized. */
+};
+int xv_matches_root(const struct xv_ctx *ctx, const char *root);
+int xv_can_apply(const struct xv_ctx *, const char *path);
+int xv_permit(const struct xv_ctx *, const unsigned char delegate[32],
+	      const unsigned char recipient[32], const unsigned char share[16],
+	      const unsigned char version[16], uint64_t epoch, uint64_t *expires);
+int xv_cached(const struct xv_ctx *, const unsigned char owner[32], const unsigned char share[16],
+	      const unsigned char version[16], uint64_t epoch, int *fd, unsigned char key[32]);
+/* NULL recipient lists local records, including expired publications.
+ * A non-NULL recipient lists only active publications for that public key.
+ * The callback executes under a shared vault lock; do not re-enter the vault. */
+int xv_list(const struct xv_ctx *, const unsigned char *recipient, xv_cb, void *);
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
+int xv_forget(const struct xv_ctx *, const unsigned char owner[32], const unsigned char share[16],
+	      const unsigned char version[16], uint64_t epoch);
+int xv_apply_cached(const struct xv_ctx *, const struct xv_item *, int sealed, xv_guard, void *);
+int xv_restore_mode(const struct xv_ctx *, const struct xv_item *, int sealed, xv_guard, void *);
+/*
+ * Positioned, complete, authenticated-owner spool. The key comes from a
+ * mutually authenticated session. The guard installs the Git protections.
+ */
+int xv_receive(const struct xv_ctx *, const unsigned char owner[32], const struct xv_item *,
+	       const unsigned char key[32], int input_fd, int sealed_only, xv_guard, void *);
+#endif
diff --git a/xfile/vault/vault-internal.h b/xfile/vault/vault-internal.h
new file mode 100644
index 0000000000000000000000000000000000000000..e8e984a678627baaad65ff8472037ce047aff64d
--- /dev/null
+++ b/xfile/vault/vault-internal.h
@@ -0,0 +1,12 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+#ifndef XFILE_VAULT_INTERNAL_H
+#define XFILE_VAULT_INTERNAL_H
+
+#include "xfile/vault/xfvault.h"
+
+struct xv_store {
+	const char *path, *root;
+	unsigned char wrap[32];
+};
+
+#endif
diff --git a/xfile/xfaudit.c b/xfile/vault/xfaudit.c
similarity index 97%
rename from xfile/xfaudit.c
rename to xfile/vault/xfaudit.c
index 7da2dadcc12b8deb057ad5ce45c96dbb7ba7759e..55619bea6cde94cda09e4ea4126236e9d897670e 100644
--- a/xfile/xfaudit.c
+++ b/xfile/vault/xfaudit.c
@@ -8,8 +8,10 @@
 #ifndef _POSIX_C_SOURCE
 # define _POSIX_C_SOURCE 200809L
 #endif
-#include "xfaudit.h"
-#include "xfcrypto.h"
+#include "xfile/vault/xfaudit.h"
+#include "xfile/protect/validate.h"
+#include "xfile/core/item.h"
+#include "xfile/crypto/xfcrypto.h"
 #include <sys/stat.h>
 #include <fcntl.h>
 #include <unistd.h>
@@ -198,7 +200,7 @@ static int decode(const unsigned char *p, size_t n, struct xv_event *e)
 	memcpy(e->acl, p, a * 32);
 	p += a * 32;
 	memcpy(e->via, p, b * 32);
-	return e->sequence && xv_stored_path_ok(e->path) ? 0 : 6;
+	return e->sequence && xfile_stored_path_ok(e->path) ? 0 : 6;
 }
 
 /* Read all records before invoking callbacks or appending a new event. */
diff --git a/xfile/xfaudit.h b/xfile/vault/xfaudit.h
similarity index 96%
rename from xfile/xfaudit.h
rename to xfile/vault/xfaudit.h
index 2b1f6b20abd153c10ad9ce6375eeba35ba0145eb..4af3153c0604d7bf3aefdab43bba1625908d4b1c 100644
--- a/xfile/xfaudit.h
+++ b/xfile/vault/xfaudit.h
@@ -1,7 +1,7 @@
 /* SPDX-License-Identifier: GPL-2.0-only */
 #ifndef XF_AUDIT_H
 #define XF_AUDIT_H
-#include "xfvault.h"
+#include "xfile/core/item.h"
 typedef int (*xfa_state)(void *, unsigned char, const struct xv_event *, unsigned char[32], int *);
 /* Called only under the worktree vault lock. 'M' compares the desired record
  * digest, 'D' tests record absence, 'G' tests immutable-object absence. */
diff --git a/xfile/vault/xfvault.c b/xfile/vault/xfvault.c
new file mode 100644
index 0000000000000000000000000000000000000000..e519d78166773333eb8bfdc8a9fe907591c40035
--- /dev/null
+++ b/xfile/vault/xfvault.c
@@ -0,0 +1,1212 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+/* Per-worktree encrypted item store. All record and object names are random
+ * identifiers. Private metadata is authenticated under the caller's wrap key. */
+#include "xfile/core/posix-dir.h"
+#include "wrapper.h"
+#include "xfile/protect/validate.h"
+#include "xfile/core/item.h"
+#include "xfile/vault/transaction-internal.h"
+#include "xfile/crypto/xfcrypto.h"
+#include "xfile/protect/xfunicode.h"
+#include "xfile/vault/xfaudit.h"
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
+
+void xv_store_close(struct xv_store *store)
+{
+	if (!store)
+		return;
+	xf_wipe(store->wrap, sizeof(store->wrap));
+	free(store);
+}
+
+int xv_store_open(struct xv_store **out, const char *path, const char *root,
+		  int (*unlock)(unsigned char key[32]))
+{
+	struct xv_store *store;
+	int rc;
+
+	*out = NULL;
+	store = calloc(1, sizeof(*store));
+	if (!store)
+		return 7;
+	rc = unlock(store->wrap);
+	if (rc) {
+		xv_store_close(store);
+		return rc;
+	}
+	store->path = path;
+	store->root = root;
+	*out = store;
+	return 0;
+}
+
+const char *xv_store_path(const struct xv_ctx *ctx)
+{
+	return ctx->storage->path;
+}
+
+int xv_matches_root(const struct xv_ctx *ctx, const char *root)
+{
+	return !strcmp(ctx->storage->root, root);
+}
+
+#define XV_META		(XV_PATH + XV_ACL * 64 + 256)
+
+void xv_objname(char name[36], char type, const unsigned char id[16])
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
+int xv_new_name(char name[36], char type)
+{
+	unsigned char id[16];
+	if (xf_random(id, sizeof(id)))
+		return -1;
+	xv_objname(name, type, id);
+	return 0;
+}
+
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
+int xv_parent_at(int root, const char *path, int create, char leaf[256])
+{
+	char tmp[XV_PATH], *p, *slash;
+	int cur = openat(root, ".", DIRFLAGS);
+	if (!xfile_path_ok(path) || cur < 0) {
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
+int xv_enter(struct locked *l, const struct xv_ctx *c, int write_lock)
+{
+	struct stat st;
+	l->ctx = c;
+	l->lock = -1;
+	l->dir = open(c->storage->path, DIRFLAGS);
+	if (l->dir < 0)
+		return 7;
+	if (fstat(l->dir, &st) || st.st_uid != geteuid() || (st.st_mode & 077))
+		goto fail;
+	l->lock = openat(l->dir, "lock", O_RDWR | O_CREAT | O_NOFOLLOW | O_CLOEXEC | O_NONBLOCK, 0600);
+	if (l->lock < 0 || fstat(l->lock, &st) || !S_ISREG(st.st_mode) ||
+	    st.st_uid != geteuid() || st.st_nlink != 1 || (st.st_mode & 077))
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
+		int rc = xv_audit_replay(l);
+		if (!rc)
+			rc = xv_recover_pending(l);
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
+void xv_leave(struct locked *l)
+{
+	close(l->lock);
+	close(l->dir);
+}
+/* Withdrawal invalidates work already in flight. The existing lock inode is
+ * stable across processes. Empty legacy locks have all-zero generation. */
+int xv_transfer_generation(struct locked *l, unsigned char out[16], int renew)
+{
+	ssize_t n;
+	if (lseek(l->lock, 0, SEEK_SET) < 0)
+		return 7;
+	if (renew)
+		return xf_random(out, 16) || write_in_full(l->lock, out, 16) < 0 || fsync(l->lock) ? 7 : 0;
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
+	int rc = xv_enter(&l, ctx, 0);
+	if (!rc) {
+		rc = xv_transfer_generation(&l, transfer->generation, 0);
+		xv_leave(&l);
+	}
+	if (!rc)
+		ctx->transfer = transfer;
+	return rc;
+}
+
+int xv_timed_out(uint64_t expires)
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
+	put_be64(p, r->item.epoch);
+	p += 8;
+	put_be64(p, r->item.expires);
+	p += 8;
+	put_be64(p, r->item.bytes);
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
+	r->item.epoch = get_be64(p);
+	p += 8;
+	r->item.expires = get_be64(p);
+	p += 8;
+	r->item.bytes = get_be64(p);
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
+	    !xfile_stored_path_ok((const char *)p))
+		return 6;
+	memcpy(r->item.path, p, (size_t)(end - p));
+	return 0;
+}
+static int meta_key(const struct locked *l, const unsigned char salt[32], unsigned char out[32])
+{
+	const char label[] = "Git XFile private item metadata v1";
+	return xf_hkdf(salt, 32, l->ctx->storage->wrap, 32, label, sizeof(label) - 1, out, 32);
+}
+int xv_put_named(struct locked *l, const struct record *r, char type)
+{
+	char tmp[36], name[36];
+	unsigned char buf[XV_META], salt[32], key[32], tag[16], nonce[12] = { 0 };
+	size_t n = encode_record(r, buf);
+	int fd = -1, rc = 7;
+	xv_objname(name, type, r->item.share);
+	if (xv_new_name(tmp, 't') || xf_random(salt, 32) || meta_key(l, salt, key) ||
+	    xf_seal(key, nonce, name, 34, buf, n, buf, tag))
+		goto out;
+	fd = openat(l->dir, tmp, O_EXCL | O_WRONLY | O_CREAT | O_CLOEXEC, 0600);
+	if (fd < 0)
+		goto out;
+	if (write_in_full(fd, salt, 32) >= 0 && write_in_full(fd, buf, n) >= 0 &&
+	    write_in_full(fd, tag, 16) >= 0 &&
+	    !fsync(fd) && !renameat(l->dir, tmp, l->dir, name))
+		rc = fsync(l->dir) ? 7 : 0;
+	close(fd);
+	unlinkat(l->dir, tmp, 0);
+out:
+	xf_wipe(key, sizeof(key));
+	xf_wipe(buf, sizeof(buf));
+	return rc;
+}
+int xv_get_record(struct locked *l, const char *name, struct record *r)
+{
+	unsigned char buf[XV_META], salt[32], key[32], tag[16], nonce[12] = { 0 };
+	struct stat st;
+	int fd = openat(l->dir, name, FILEFLAGS), rc = 6;
+	if (fd < 0)
+		return errno == ENOENT ? 5 : 7;
+	if (fstat(fd, &st) || !S_ISREG(st.st_mode) || st.st_uid != geteuid() ||
+	    st.st_nlink != 1 || (st.st_mode & 077) ||
+	    st.st_size < 48 || st.st_size > (off_t)(sizeof(buf) + 48))
+		goto out;
+	{
+		size_t n = (size_t)st.st_size - 48;
+		if (read_in_full(fd, salt, 32) != 32 || read_in_full(fd, buf, n) != (ssize_t)n || read_in_full(fd, tag, 16) != 16 ||
+		    !xv_at_eof(fd) || meta_key(l, salt, key) || xf_open(key, nonce, name, 34, buf, n, tag, buf))
+			goto out;
+		rc = decode_record(r, buf, n);
+		if (!rc) {
+			char actual[36];
+			xv_objname(actual, *name, r->item.share);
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
+		xv_objname(name, 'v', event->version);
+		*present = !fstatat(l->dir, name, &st, AT_SYMLINK_NOFOLLOW);
+		return *present || errno == ENOENT ? 0 : 7;
+	} else {
+		struct record r;
+		int rc;
+		xv_objname(name, 'm', event->share);
+		rc = xv_get_record(l, name, &r);
+		*present = !rc;
+		if (!rc)
+			record_digest(&r, digest);
+		xf_wipe(&r, sizeof(r));
+		return rc == 5 ? 0 : rc;
+	}
+}
+int xv_audit_replay(struct locked *l)
+{
+	return xfa_recover(l->dir, l->ctx->storage->wrap, audit_probe, l);
+}
+int xv_audit_begin(struct locked *l, const struct record *r, const char *operation,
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
+	rc = xfa_prepare(l->dir, l->ctx->storage->wrap, mode, desired, &e);
+	xf_wipe(&e, sizeof(e));
+	return rc;
+}
+int xv_put_record(struct locked *l, const struct record *r)
+{
+	struct record old;
+	char name[36];
+	unsigned char desired[32], before[32];
+	unsigned changes = 0;
+	int rc, exists;
+	const char *operation;
+	xv_objname(name, 'm', r->item.share);
+	rc = xv_get_record(l, name, &old);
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
+	rc = xv_audit_begin(l, r, operation, 'M', changes, desired);
+	if (!rc) {
+		int mutated = xv_put_named(l, r, 'm');
+		rc = xv_audit_replay(l);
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
+	int rc = xv_enter(&l, c, 1);
+	if (!rc) {
+		rc = xfa_read(l.dir, c->storage->wrap, fn, arg);
+		xv_leave(&l);
+	}
+	return rc;
+}
+
+int xv_valid_name(const char *s, char type)
+{
+	return strlen(s) == 34 && s[0] == type && s[1] == '-' && strspn(s + 2, "0123456789abcdef") == 32;
+}
+int xv_records(struct locked *l, walk_record fn, void *arg)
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
+		if (!xv_valid_name(e->d_name, 'm'))
+			continue;
+		rc = xv_get_record(l, e->d_name, &r);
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
+	if (r->item.received || xv_timed_out(r->item.expires))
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
+	/* A local listing may be the first command after an interrupted
+	 * materialization. Complete recovery before reporting its state. */
+	int rc = xv_enter(&l, c, !peer && !default_only);
+	if (rc)
+		return rc;
+	rc = xv_records(&l, list_record, &a);
+	xv_leave(&l);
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
+	rc = xv_enter(&l, c, 0);
+	if (rc)
+		return rc;
+	for (i = 0; i < nr; i++) {
+		const struct xv_item *expected = &items[i];
+		char name[36];
+		xv_objname(name, 'm', expected->share);
+		rc = xv_get_record(&l, name, &r);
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
+	if (!rc && xv_timed_out(earliest))
+		rc = 3;
+	xf_wipe(&r, sizeof(r));
+	xv_leave(&l);
+	return rc;
+}
+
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
+int xv_lookup(struct locked *l, const char *path, struct record *r, int *found)
+{
+	struct lookup a = { path, r, 0, 0 };
+	int rc = xv_records(l, lookup_record, &a);
+	*found = a.found;
+	return rc ? rc : (a.overlap ? 3 : 0);
+}
+
+int xv_if_unused(const struct xv_ctx *ctx, const char *path,
+		 int (*action)(const char *, void *), void *data)
+{
+	struct locked l;
+	struct record record;
+	int found, rc = xv_enter(&l, ctx, 1);
+
+	if (rc)
+		return rc;
+	rc = xv_lookup(&l, path, &record, &found);
+	xf_wipe(&record, sizeof(record));
+	if (!rc)
+		rc = found ? 3 : action(path, data);
+	xv_leave(&l);
+	return rc;
+}
+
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
+	int rc = xfa_open_blob(l->dir, l->ctx->storage->wrap, PAIR_INTENT,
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
+		uint64_t epoch = get_be64(row + 32);
+		char file[36];
+		xv_objname(file, 'm', row);
+		rc = xv_get_record(l, file, &r);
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
+		rc = xv_put_record(l, &r);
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
+	rc = xv_enter(&l, ctx, 1);
+	if (rc)
+		return rc;
+	memcpy(intent, "XPG1", 4);
+	memcpy(intent + 4, pub, 32);
+	for (i = 0; i < count; i++) {
+		const struct xv_item *offer = &offers[i];
+		char name[36];
+		size_t j;
+		xv_objname(name, 'm', offer->share);
+		rc = xv_get_record(&l, name, &r);
+		if (rc)
+			goto out;
+		if (r.item.kind != 'd' || r.item.received || xv_timed_out(r.item.expires) ||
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
+		put_be64(intent + size + 32, offer->epoch);
+		size += PAIR_ENTRY;
+	}
+	if (size != PAIR_HEADER) {
+		rc = xfa_save_blob(l.dir, ctx->storage->wrap, PAIR_INTENT, intent, size);
+		if (!rc)
+			rc = recover_pair(&l);
+	}
+out:
+	xv_leave(&l);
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
+	if (!xfile_path_ok(path) || n > XV_ACL || (n && !acl) || nvia > XV_ACL || (nvia && !via))
+		return 2;
+	rc = xv_enter(&l, c, 1);
+	if (rc)
+		return rc;
+	rc = xv_lookup(&l, path, &old, &found);
+	if (rc)
+		goto out;
+	if (found && old.item.received) {
+		rc = 3;
+		goto out;
+	}
+	root = open(c->storage->root, DIRFLAGS);
+	if (root < 0 || (parent = xv_parent_at(root, path, 0, leaf)) < 0) {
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
+		xv_objname(m, 'm', r.item.share);
+		rc = xv_get_record(&l, m, &check);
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
+		xv_objname(obj, 'v', r.item.version);
+		fd = openat(l.dir, obj, O_CREAT | O_EXCL | O_WRONLY | O_CLOEXEC, 0600);
+		if (fd < 0)
+			goto out;
+		created = 1;
+	}
+	rc = xv_snapshot(parent, leaf, &r, fd, r.digest, &r.item.kind, &r.item.bytes);
+	if (rc || dry_run)
+		goto out;
+	rc = xv_snapshot(parent, leaf, &r, -1, second, &kind, &bytes);
+	if (rc || memcmp(second, r.digest, 32) || kind != r.item.kind || bytes != r.item.bytes) {
+		if (!rc)
+			rc = 3;
+		goto out;
+	}
+	if (found && !xv_timed_out(old.item.expires) && !memcmp(old.digest, r.digest, 32)) {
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
+	rc = xv_put_record(&l, &r);
+	/* On directory fsync failure a rename may already be visible. Keep the
+	 * new object in that ambiguous case rather than orphaning a live record. */
+	committed = !found || memcmp(old.item.version, r.item.version, 16);
+	if (!rc && found && committed) {
+		xv_objname(oldobj, 'v', old.item.version);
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
+	xv_leave(&l);
+	xf_wipe(&r, sizeof(r));
+	xf_wipe(&old, sizeof(old));
+	return rc;
+}
+static int erase_as(struct locked *l, const char *name, struct record *r, struct xv_summary *summary, const char *operation)
+{
+	char obj[36];
+	unsigned char absent[32] = { 0 };
+	int deleted, rc = xv_audit_begin(l, r, operation, 'D', XV_AUDIT_REMOVED, absent);
+	if (rc)
+		return rc;
+	xv_objname(obj, 'v', r->item.version);
+	deleted = unlinkat(l->dir, name, 0) || fsync(l->dir);
+	rc = xv_audit_replay(l);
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
+	if (!xfile_stored_path_ok(path))
+		return 2;
+	rc = xv_enter(&l, c, 1);
+	if (rc)
+		return rc;
+	{
+		unsigned char generation[16];
+		rc = xv_transfer_generation(&l, generation, 1);
+	}
+	if (!rc)
+		rc = xv_lookup(&l, path, &r, &found);
+	if (!rc && found) {
+		xv_objname(name, 'm', r.item.share);
+		rc = erase_record(&l, name, &r, summary);
+	}
+	xv_leave(&l);
+	xf_wipe(&r, sizeof(r));
+	return rc;
+}
+int xv_clean_report(const struct xv_ctx *c, struct xv_summary *summary)
+{
+	struct locked l;
+	int rc = xv_enter(&l, c, 1);
+	if (rc)
+		return rc;
+	{
+		unsigned char generation[16];
+		rc = xv_transfer_generation(&l, generation, 1);
+	}
+	if (!rc)
+		rc = xv_records(&l, erase_record, summary);
+	xv_leave(&l);
+	return rc;
+}
+static int authorize(struct locked *l, const unsigned char peer[32], const unsigned char share[16],
+		     const unsigned char version[16], uint64_t epoch, struct record *r)
+{
+	char name[36];
+	int rc;
+	if (!peer)
+		return 5;
+	xv_objname(name, 'm', share);
+	rc = xv_get_record(l, name, r);
+	if (rc)
+		return rc;
+	return visible(l->ctx, r, peer) && !memcmp(version, r->item.version, 16) && epoch == r->item.epoch ? 0 : 5;
+}
+int xv_allowed(const struct xv_ctx *c, const unsigned char peer[32], const unsigned char share[16],
+	       const unsigned char version[16], uint64_t epoch)
+{
+	struct locked l;
+	struct record r;
+	int rc = xv_enter(&l, c, 0);
+	if (rc)
+		return rc;
+	rc = authorize(&l, peer, share, version, epoch, &r);
+	xv_leave(&l);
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
+	int rc = xv_enter(&l, c, 0);
+	if (rc)
+		return rc;
+	*fd = -1;
+	rc = authorize(&l, peer, share, version, epoch, &r);
+	if (!rc) {
+		xv_objname(obj, 'v', version);
+		*fd = openat(l.dir, obj, FILEFLAGS);
+		if (*fd < 0 || fstat(*fd, &st) || !S_ISREG(st.st_mode)) {
+			if (*fd >= 0)
+				close(*fd);
+			*fd = -1;
+			rc = 7;
+		} else
+			memcpy(key, r.key, 32);
+	}
+	xv_leave(&l);
+	xf_wipe(&r, sizeof(r));
+	return rc;
+}
+int xv_permit(const struct xv_ctx *c, const unsigned char delegate[32], const unsigned char recipient[32],
+	      const unsigned char share[16], const unsigned char version[16], uint64_t epoch, uint64_t *expires)
+{
+	struct locked l;
+	struct record r;
+	int rc = xv_enter(&l, c, 0);
+	if (rc)
+		return rc;
+	rc = authorize(&l, recipient, share, version, epoch, &r);
+	if (!rc && (!visible(c, &r, delegate) || !key_in((const unsigned char(*)[32])r.via, r.nvia, delegate)))
+		rc = 5;
+	if (!rc)
+		*expires = r.item.expires;
+	xv_leave(&l);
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
+	int rc = xv_enter(&l, c, 0);
+	if (rc)
+		return rc;
+	*fd = -1;
+	xv_objname(name, 'm', share);
+	rc = xv_get_record(&l, name, &r);
+	if (!rc && (!r.item.received || xv_timed_out(r.item.expires) || memcmp(r.owner, owner, 32) ||
+		    memcmp(r.item.version, version, 16) || r.item.epoch != epoch))
+		rc = 5;
+	if (!rc) {
+		xv_objname(name, 'v', version);
+		*fd = openat(l.dir, name, FILEFLAGS);
+		if (*fd < 0 || fstat(*fd, &st) || !S_ISREG(st.st_mode)) {
+			if (*fd >= 0)
+				close(*fd);
+			*fd = -1;
+			rc = 7;
+		} else if (key)
+			memcpy(key, r.key, 32);
+	}
+	xv_leave(&l);
+	xf_wipe(&r, sizeof(r));
+	return rc;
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
+	int rc = xv_enter(&l, c, 1);
+	if (rc)
+		return rc;
+	xv_objname(name, 'm', share);
+	rc = xv_get_record(&l, name, &r);
+	if (!rc && r.item.received && !memcmp(owner, r.owner, 32) &&
+	    !memcmp(version, r.item.version, 16) && r.item.epoch == epoch)
+		rc = erase_as(&l, name, &r, NULL, "owner-withdrawal");
+	if (rc == 5)
+		rc = 0;
+	xv_leave(&l);
+	xf_wipe(&r, sizeof(r));
+	return rc;
+}
+
+int xv_digest(const struct xv_ctx *c, const unsigned char recipient[32], const unsigned char share[16],
+	      const unsigned char version[16], uint64_t epoch, unsigned char digest[32])
+{
+	struct locked l;
+	struct record r;
+	int rc = xv_enter(&l, c, 0);
+	if (rc)
+		return rc;
+	rc = authorize(&l, recipient, share, version, epoch, &r);
+	if (!rc)
+		memcpy(digest, r.digest, 32);
+	xv_leave(&l);
+	xf_wipe(&r, sizeof(r));
+	return rc;
+}
diff --git a/xfile/vault/xfvault.h b/xfile/vault/xfvault.h
new file mode 100644
index 0000000000000000000000000000000000000000..fa18aad2cffd8cedb1057c2642144f64903d7d70
--- /dev/null
+++ b/xfile/vault/xfvault.h
@@ -0,0 +1,56 @@
+#ifndef XF_VAULT_H
+#define XF_VAULT_H
+#include <stddef.h>
+#include <stdint.h>
+#include "xfile/vault/transfer.h"
+
+/*
+ * The owner keeps path and root alive until close. Transfer views borrow
+ * the resulting store and must not outlive it. Failure leaves *out NULL.
+ */
+int xv_store_open(struct xv_store **out, const char *path, const char *root,
+		  int (*unlock)(unsigned char key[32]));
+void xv_store_close(struct xv_store *store);
+
+/*
+ * Construct streams only in Core. All pointers are borrowed for the duration
+ * of a synchronous operation, including its joined workers. Never install a
+ * guard supplied by the network side.
+ */
+struct xv_stream {
+	struct xv_ctx view;
+	enum { XV_INVENTORY, XV_FETCH, XV_SERVE } mode;
+	const unsigned char *recipient;
+	struct xv_link_grant scope;
+	int sealed;
+	xv_guard guard;
+	void *guard_data;
+};
+
+struct xv_transfer {
+	unsigned char generation[16];
+	void (*release_guard)(void *);
+};
+const char *xv_store_path(const struct xv_ctx *ctx);
+int xv_audit(const struct xv_ctx *, xv_event_cb, void *);
+int xv_begin_transfer(struct xv_ctx *, struct xv_transfer *);
+int xv_add_via(const struct xv_ctx *, const char *, const unsigned char (*)[32],
+	       size_t, int replace_acl, uint64_t expires, int set_expiry, int dry_run,
+	       const unsigned char (*via)[32], size_t nvia, int replace_via);
+/* A confirmed invitation authorizes only the offered immutable directory
+ * records. Preflight and publication share the worktree vault lock. */
+int xv_pair_grant(const struct xv_ctx *, const struct xv_item *offers, size_t count,
+		  const unsigned char pub[32]);
+int xv_preview(const struct xv_ctx *, const char *path, struct xv_summary *);
+int xv_clean_report(const struct xv_ctx *, struct xv_summary *);
+int xv_del_report(const struct xv_ctx *, const char *, struct xv_summary *);
+int xv_gc(const struct xv_ctx *);
+/*
+ * Recover and check under the exclusive vault lock. Like receive, the
+ * action may try the index lock without waiting. Never re-enter the vault.
+ */
+int xv_if_unused(const struct xv_ctx *ctx, const char *path,
+		 int (*action)(const char *, void *), void *data);
+/* Local owned snapshots explicitly eligible for automatic project sharing. */
+int xv_list_linkable(const struct xv_ctx *, xv_cb, void *);
+#endif
diff --git a/xfile/xfkeychain.c b/xfile/xfkeychain.c
deleted file mode 100644
index e01f394126764cb9f41609bb10b0196206bd2750..0000000000000000000000000000000000000000
--- a/xfile/xfkeychain.c
+++ /dev/null
@@ -1,116 +0,0 @@
-/* SPDX-License-Identifier: GPL-2.0-only */
-#include "xfkeychain.h"
-
-#ifdef __APPLE__
-#include <CoreFoundation/CoreFoundation.h>
-#include <Security/SecBase.h>
-#include <Security/SecItem.h>
-#include <stdio.h>
-#include <string.h>
-
-/* Standard user-context command-line Git targets the macOS file-based
- * keychain. This uses neither a shared access group nor iCloud sync. */
-static CFMutableDictionaryRef item_query(const char *account)
-{
-	CFStringRef account_name;
-	CFMutableDictionaryRef query;
-
-	account_name = CFStringCreateWithCString(kCFAllocatorDefault, account,
-						kCFStringEncodingASCII);
-	if (!account_name)
-		return NULL;
-	query = CFDictionaryCreateMutable(kCFAllocatorDefault, 0,
-					  &kCFTypeDictionaryKeyCallBacks,
-					  &kCFTypeDictionaryValueCallBacks);
-	if (query) {
-		CFDictionarySetValue(query, kSecClass, kSecClassGenericPassword);
-		CFDictionarySetValue(query, kSecAttrService, CFSTR("org.git-scm.xfile.wrap.v1"));
-		CFDictionarySetValue(query, kSecAttrAccount, account_name);
-	}
-	CFRelease(account_name);
-	return query;
-}
-
-int xk_supported(void)
-{
-	return 1;
-}
-
-static void keychain_error(const char *operation, OSStatus status)
-{
-	fprintf(stderr, "xfile: macOS Keychain could not %s the device wrapping key (OSStatus %ld). "
-		"Check the current user's default keychain and Git's access to it.\n",
-		operation, (long)status);
-}
-
-enum xk_result xk_read(const char *account, unsigned char key[32])
-{
-	CFMutableDictionaryRef query = item_query(account);
-	CFTypeRef object = NULL;
-	OSStatus status;
-	enum xk_result result = XK_DENIED;
-
-	if (!query)
-		return result;
-	CFDictionarySetValue(query, kSecReturnData, kCFBooleanTrue);
-	CFDictionarySetValue(query, kSecMatchLimit, kSecMatchLimitOne);
-	status = SecItemCopyMatching(query, &object);
-	if (status == errSecItemNotFound)
-		result = XK_ABSENT;
-	else if (status == errSecSuccess && object &&
-		 CFGetTypeID(object) == CFDataGetTypeID() &&
-		 CFDataGetLength((CFDataRef)object) == 32) {
-		CFDataGetBytes((CFDataRef)object, CFRangeMake(0, 32), key);
-		result = XK_OK;
-	} else if (status != errSecSuccess)
-		keychain_error("read", status);
-	else
-		fputs("xfile: the XFile Keychain item has an invalid format.\n", stderr);
-	if (object)
-		CFRelease(object);
-	CFRelease(query);
-	return result;
-}
-
-enum xk_result xk_add(const char *account, const unsigned char key[32])
-{
-	CFMutableDictionaryRef query = item_query(account);
-	CFDataRef value;
-	OSStatus status;
-
-	if (!query)
-		return XK_DENIED;
-	value = CFDataCreateWithBytesNoCopy(kCFAllocatorDefault, key, 32, kCFAllocatorNull);
-	if (!value) {
-		CFRelease(query);
-		return XK_DENIED;
-	}
-	CFDictionarySetValue(query, kSecAttrLabel, CFSTR("Git XFile device wrapping key"));
-	CFDictionarySetValue(query, kSecValueData, value);
-	status = SecItemAdd(query, NULL);
-	CFRelease(query);
-	CFRelease(value);
-	if (status == errSecDuplicateItem)
-		return XK_DUPLICATE;
-	if (status != errSecSuccess)
-		keychain_error("create", status);
-	return status == errSecSuccess ? XK_OK : XK_DENIED;
-}
-#else
-int xk_supported(void)
-{
-	return 0;
-}
-enum xk_result xk_read(const char *account, unsigned char key[32])
-{
-	(void)account;
-	(void)key;
-	return XK_DENIED;
-}
-enum xk_result xk_add(const char *account, const unsigned char key[32])
-{
-	(void)account;
-	(void)key;
-	return XK_DENIED;
-}
-#endif
diff --git a/xfile/xfkeychain.h b/xfile/xfkeychain.h
deleted file mode 100644
index ac3e7c9cb4ffe1eb38c980200522bf18449a6e20..0000000000000000000000000000000000000000
--- a/xfile/xfkeychain.h
+++ /dev/null
@@ -1,19 +0,0 @@
-/* SPDX-License-Identifier: GPL-2.0-only */
-#ifndef XF_KEYCHAIN_H
-#define XF_KEYCHAIN_H
-
-enum xk_result {
-	XK_OK,
-	XK_ABSENT,
-	XK_DUPLICATE,
-	XK_DENIED,
-};
-
-int xk_supported(void);
-enum xk_result xk_read(const char *account, unsigned char key[32]);
-enum xk_result xk_add(const char *account, const unsigned char key[32]);
-
-/* Explicit enrollment from an existing owner-controlled recovery file. */
-int xp_keychain_import(void);
-
-#endif
diff --git a/xfile/xfpeer.h b/xfile/xfpeer.h
deleted file mode 100644
index cae7a9e7cebd4ff5f8786e04fc3e059dc3f7a833..0000000000000000000000000000000000000000
--- a/xfile/xfpeer.h
+++ /dev/null
@@ -1,28 +0,0 @@
-#ifndef XF_PEER_H
-#define XF_PEER_H
-#include "xfvault.h"
-struct xh_config;
-struct xh_node;
-int xp_link_serve(const struct xv_ctx *, const struct xh_config *, const char *name,
-		  const struct xv_item *offers, size_t count);
-int xp_link_clone(const struct xv_ctx *, const struct xh_config *, const struct xh_node *,
-		  size_t count, const char *host, const char *dir, const char *file, int all, int sealed,
-		  xv_guard, void *);
-int xp_gc_parts(const struct xv_ctx *, int discard_all);
-void xp_hex(const unsigned char *, size_t, char *);
-int xp_pin_state_path(char out[XV_PATH]);
-int xp_state_path(char out[XV_PATH]);
-int xp_file_path(char out[XV_PATH]);
-int xp_bootstrap(int allow_new);
-int xp_legacy_local(void);
-int xp_wrap(unsigned char out[32]);
-int xp_peer_key(const char *alias, unsigned char out[32]);
-int xp_check_root(const char *root);
-int xp_serve(const struct xv_ctx *, int prebound);
-int xp_service(const struct xv_ctx *ctx, int argc, const char **argv);
-int xp_fetch(const struct xv_ctx *ctx, const char *host, const char *dir, const char *file,
-	     int list_only, int json, int sealed_only, xv_guard guard, void *opaque);
-int xp_pick_fetch(const struct xv_ctx *ctx, const char *host, int sealed,
-		  xv_guard guard, void *opaque);
-int xp_workspace(const char *root,unsigned char out[16]);
-#endif
diff --git a/xfile/xfpeer_int.h b/xfile/xfpeer_int.h
deleted file mode 100644
index 4e68c19cd7e822a516f494f92db6f4c75bcf2d83..0000000000000000000000000000000000000000
--- a/xfile/xfpeer_int.h
+++ /dev/null
@@ -1,51 +0,0 @@
-#ifndef XF_PEER_INT_H
-#define XF_PEER_INT_H
-#if defined(__APPLE__) && !defined(_DARWIN_C_SOURCE)
-#define _DARWIN_C_SOURCE 1
-#endif
-#include "xfpeer.h"
-#include "xfcrypto.h"
-#define XP_MAX_PEERS 64
-#define XP_ENDPOINT  512
-#define XP_ALIAS     64
-#define XP_FRAME     32768
-struct xp_node {
-	char alias[XP_ALIAS], endpoint[XP_ENDPOINT];
-	unsigned char pub[32];
-	int prefer_relay; /* Chosen on successful authenticated inventory. */
-};
-struct xh_config;
-struct xh_node;
-struct xp_profile {
-	char root[XV_PATH], name[XP_ALIAS], listen[XP_ENDPOINT], discovery[16];
-	unsigned char workspace[16];
-	struct xp_node nodes[XP_MAX_PEERS];
-	size_t count;
-	const struct xh_config *link; /* Transient authenticated routing for link/clone. */
-	const struct xh_node *linked_nodes;
-	int pair_existing; /* Local snapshot flag, never serialized. */
-};
-struct xp_session {
-	int fd;
-	unsigned char send_key[32], recv_key[32], remote[32];
-	uint64_t send_ctr, recv_ctr;
-	int64_t deadline_ms; /* absolute CLOCK_MONOTONIC milliseconds, zero for ordinary peer I/O */
-};
-int xp_handshake(struct xp_session *, int fd, int initiator, const unsigned char secret[32],
-		 const unsigned char responder[32], const unsigned char workspace[16]);
-int xp_handshake_until(struct xp_session *, int fd, int initiator,
-		       const unsigned char secret[32], const unsigned char responder[32],
-		       const unsigned char workspace[16], int64_t deadline_ms);
-int64_t xp_monotonic_ms(void);
-int xp_pair_io(int fd, void *buf, size_t n, int writing, int64_t deadline);
-int xp_send(struct xp_session *, const void *, size_t);
-int xp_recv(struct xp_session *, void *, size_t, size_t *);
-int xp_device_name(char name[XP_ALIAS]);
-int xp_load_profile(struct xp_profile *);
-int xp_load_secret(unsigned char secret[32]);
-int xp_ident(int init);
-int xp_config(const char *path, int save);
-int xp_home(char out[XV_PATH]);
-int xp_decode_hex(const char *, unsigned char *, size_t);
-int xp_endpoint(const char *value, char *host, size_t hostcap, char port[6]);
-#endif
diff --git a/xfile/xfrange.h b/xfile/xfrange.h
deleted file mode 100644
index 45e5ef16d5f3b3cbacb7f7af6183f96698c44efd..0000000000000000000000000000000000000000
--- a/xfile/xfrange.h
+++ /dev/null
@@ -1,26 +0,0 @@
-/* SPDX-License-Identifier: GPL-2.0-only */
-#ifndef XF_RANGE_H
-#define XF_RANGE_H
-#include "xfpeer_int.h"
-
-enum xr_packet {
-	XR_LIST = 48, XR_CAPS, XR_OPEN, XR_OWNER, XR_DEPUTY, XR_BLOCK,
-	XR_DATA, XR_HASH, XR_FINISH, XR_CONFIRMED, XR_DENIED, XR_BUSY
-};
-struct xr_receive {
-	const struct xv_ctx *vault;
-	const struct xp_profile *profile;
-	const struct xp_node *source;
-	const unsigned char *secret;
-	struct xv_item *item;
-	unsigned char *key;
-	int partdir, datafd, sealed;
-	unsigned max_lanes;
-	const char *partname;
-	xv_guard guard;
-	void *guard_arg;
-};
-int xp_range_serve(const struct xv_ctx *, struct xp_session *, const struct xp_profile *,
-		   const unsigned char[32], const unsigned char[32], const unsigned char *, size_t);
-int xp_range_fetch(struct xr_receive *, int *discard);
-#endif
diff --git a/xfile/xfvault.c b/xfile/xfvault.c
deleted file mode 100644
index 2e6915389e36acb65c56d4213f83a5518ee43a2e..0000000000000000000000000000000000000000
--- a/xfile/xfvault.c
+++ /dev/null
@@ -1,2596 +0,0 @@
-/* SPDX-License-Identifier: GPL-2.0-only */
-/* Per-worktree encrypted item store. All record and object names are random
- * identifiers. Private metadata is authenticated under the caller's wrap key. */
-#include "posix-dir.h"
-#include "xfvault.h"
-#include "xfcrypto.h"
-#include "xfunicode.h"
-#include "xfaudit.h"
-#include <sys/types.h>
-#include <sys/stat.h>
-#include <sys/file.h>
-#include <fcntl.h>
-#include <unistd.h>
-#include <dirent.h>
-#include <errno.h>
-#include <stdint.h>
-#include <stdio.h>
-#include <stdlib.h>
-#include <string.h>
-#include <strings.h>
-#include <time.h>
-#ifdef __linux__
-# include <sys/syscall.h>
-#endif
-#ifdef __APPLE__
-# include <sys/attr.h>
-#endif
-
-#define XV_CHUNK	(4U * 1024U * 1024U)
-#define XV_MAX_FILE	((uint64_t)64 << 30)
-#define XV_MAX_TREE	((uint64_t)100 << 30)
-#define XV_MAX_ITEMS	100000U
-#define XV_MAX_MANIFEST (16U << 20)
-#define XV_META		(XV_PATH + XV_ACL * 64 + 256)
-#define DIRFLAGS	(O_RDONLY | O_DIRECTORY | O_NOFOLLOW | O_CLOEXEC)
-#define FILEFLAGS	(O_RDONLY | O_NOFOLLOW | O_NONBLOCK | O_CLOEXEC)
-struct record {
-	struct xv_item item;
-	unsigned char owner[32], key[32], digest[32], applied[32], acl[XV_ACL][32], via[XV_ACL][32];
-	unsigned n, nvia, has_applied, link_default;
-};
-struct locked {
-	int dir, lock;
-	const struct xv_ctx *ctx;
-};
-static int write_all(int fd, const void *data, size_t n)
-{
-	const unsigned char *p = data;
-	while (n) {
-		ssize_t r = write(fd, p, n);
-		if (r < 0 && errno == EINTR)
-			continue;
-		if (r <= 0)
-			return -1;
-		p += r;
-		n -= (size_t)r;
-	}
-	return 0;
-}
-static int read_all(int fd, void *data, size_t n)
-{
-	unsigned char *p = data;
-	while (n) {
-		ssize_t r = read(fd, p, n);
-		if (r < 0 && errno == EINTR)
-			continue;
-		if (r <= 0)
-			return -1;
-		p += r;
-		n -= (size_t)r;
-	}
-	return 0;
-}
-static int eof(int fd)
-{
-	char b;
-	ssize_t r;
-	do {
-		r = read(fd, &b, 1);
-	} while (r < 0 && errno == EINTR);
-	return r == 0;
-}
-static void put64(unsigned char *p, uint64_t v)
-{
-	int i;
-	for (i = 7; i >= 0; i--) {
-		p[i] = (unsigned char)v;
-		v >>= 8;
-	}
-}
-static uint64_t get64(const unsigned char *p)
-{
-	uint64_t v = 0;
-	int i;
-	for (i = 0; i < 8; i++)
-		v = (v << 8) | p[i];
-	return v;
-}
-static void put32(unsigned char *p, uint32_t v)
-{
-	p[0] = v >> 24;
-	p[1] = v >> 16;
-	p[2] = v >> 8;
-	p[3] = v;
-}
-static uint32_t get32(const unsigned char *p)
-{
-	return ((uint32_t)p[0] << 24) | ((uint32_t)p[1] << 16) | ((uint32_t)p[2] << 8) | p[3];
-}
-static void objname(char name[36], char type, const unsigned char id[16])
-{
-	static const char hex[] = "0123456789abcdef";
-	int i;
-	name[0] = type;
-	name[1] = '-';
-	for (i = 0; i < 16; i++) {
-		name[2 + 2 * i] = hex[id[i] >> 4];
-		name[3 + 2 * i] = hex[id[i] & 15];
-	}
-	name[34] = 0;
-}
-static int newname(char name[36], char type)
-{
-	unsigned char id[16];
-	if (xf_random(id, sizeof(id)))
-		return -1;
-	objname(name, type, id);
-	return 0;
-}
-static int legacy_component_ok(const unsigned char *s, size_t n)
-{
-	size_t i;
-	if (!n || n > 255 || s[n - 1] == '.' || s[n - 1] == ' ' ||
-	    (n >= 4 && !strncasecmp((const char *)s, ".git", 4) && (n == 4 || s[4] == '~')) ||
-	    (n >= 5 && !strncasecmp((const char *)s, "git~", 4)))
-		return 0;
-	for (i = 0; i < n; i++) {
-		unsigned c = s[i];
-		if (c < 128) {
-			if (c < 32 || c == 127 || strchr("\\:*?\"<>|", c))
-				return 0;
-		} else {
-			/* Conservative portable set: ASCII plus unified CJK ideographs.
-			 * Other Unicode needs normalization and portable case folding. */
-			unsigned cp;
-			if (c < 0xe0 || c > 0xef || i + 2 >= n ||
-			    (s[i + 1] & 0xc0) != 0x80 || (s[i + 2] & 0xc0) != 0x80)
-				return 0;
-			cp = ((c & 15) << 12) | ((s[i + 1] & 63) << 6) | (s[i + 2] & 63);
-			if (cp < 0x4e00 || cp > 0x9fff)
-				return 0;
-			i += 2;
-		}
-	}
-	{
-		size_t stem = 0;
-		while (stem < n && s[stem] != '.')
-			stem++;
-		if ((stem == 3 && (!strncasecmp((const char *)s, "con", 3) ||
-				   !strncasecmp((const char *)s, "prn", 3) || !strncasecmp((const char *)s, "nul", 3) ||
-				   !strncasecmp((const char *)s, "aux", 3))) ||
-		    (stem == 4 && (!strncasecmp((const char *)s, "com", 3) || !strncasecmp((const char *)s, "lpt", 3)) &&
-		     s[3] >= '0' && s[3] <= '9'))
-			return 0;
-	}
-	return 1;
-}
-static int path_ok(const char *path, int legacy)
-{
-	const char *s = path, *end;
-	unsigned depth = 0;
-	if (!s || !*s || strlen(s) >= XV_PATH)
-		return 0;
-	for (;;) {
-		if (++depth > 128)
-			return 0;
-		end = strchr(s, '/');
-		if (!xfu_valid_component(s, end ? (size_t)(end - s) : strlen(s)) &&
-		    !(legacy && legacy_component_ok((const unsigned char *)s, end ? (size_t)(end - s) : strlen(s))))
-			return 0;
-		if (!end)
-			return 1;
-		s = end + 1;
-	}
-}
-int xv_path_ok(const char *path)
-{
-	return path_ok(path, 0);
-}
-int xv_stored_path_ok(const char *path)
-{
-	return path_ok(path, 1);
-}
-
-/* Authenticated old records remain listable and removable even if their names
- * are now excluded by stronger device-name rules. New capture/application
- * always validates the current rules. */
-static int no_sibling_alias(int dir, const char *component)
-{
-	DIR *d;
-	struct dirent *e;
-	int fd = openat(dir, ".", DIRFLAGS), rc = 0;
-	unsigned matches = 0;
-	if (fd < 0)
-		return -1;
-	d = fdopendir(fd);
-	if (!d) {
-		close(fd);
-		return -1;
-	}
-	for (;;) {
-		struct stat requested, actual;
-		errno = 0;
-		e = readdir(d);
-		if (!e) {
-			if (errno)
-				rc = -1;
-			break;
-		}
-		if (!xfu_disk_alias(e->d_name, component))
-			continue;
-		if (++matches != 1) {
-			rc = -1;
-			break;
-		}
-		if (!strcmp(e->d_name, component))
-			continue;
-		/* A normalizing filesystem may return an equivalent spelling
-		 * even for a just-created name. Accept only one matching inode
-		 * which the filesystem itself resolves using the requested name. */
-		if (fstatat(dir, component, &requested, AT_SYMLINK_NOFOLLOW) ||
-		    fstatat(dir, e->d_name, &actual, AT_SYMLINK_NOFOLLOW) ||
-		    requested.st_dev != actual.st_dev || requested.st_ino != actual.st_ino) {
-			rc = -1;
-			break;
-		}
-	}
-	closedir(d);
-	if (rc)
-		errno = EEXIST;
-	return rc;
-}
-
-/* Open a path's parent one component at a time. Never follow a symlink. */
-static int parent_at(int root, const char *path, int create, char leaf[256])
-{
-	char tmp[XV_PATH], *p, *slash;
-	int cur = openat(root, ".", DIRFLAGS);
-	if (!xv_path_ok(path) || cur < 0) {
-		if (cur >= 0)
-			close(cur);
-		errno = EINVAL;
-		return -1;
-	}
-	memcpy(tmp, path, strlen(path) + 1);
-	p = tmp;
-	while ((slash = strchr(p, '/')) != NULL) {
-		int next;
-		*slash = 0;
-		if (create && no_sibling_alias(cur, p)) {
-			close(cur);
-			errno = EEXIST;
-			return -1;
-		}
-		next = openat(cur, p, DIRFLAGS);
-		if (next < 0 && create && errno == ENOENT &&
-		    (!mkdirat(cur, p, 0700) || errno == EEXIST))
-			next = openat(cur, p, DIRFLAGS);
-		close(cur);
-		if (next < 0)
-			return -1;
-		cur = next;
-		p = slash + 1;
-	}
-	if (create && no_sibling_alias(cur, p)) {
-		close(cur);
-		errno = EEXIST;
-		return -1;
-	}
-	memcpy(leaf, p, strlen(p) + 1);
-	return cur;
-}
-#define PAIR_INTENT "pair-grants"
-#define PAIR_HEADER 36U /* magic and recipient public key */
-#define PAIR_ENTRY 40U  /* share ID, version ID and expected policy epoch */
-static int recover_pair(struct locked *l);
-static int recover_pending(struct locked *l);
-static int audit_replay(struct locked *l);
-static int enter(struct locked *l, const struct xv_ctx *c, int write_lock)
-{
-	struct stat st;
-	l->ctx = c;
-	l->lock = -1;
-	l->dir = open(c->store, DIRFLAGS);
-	if (l->dir < 0)
-		return 7;
-	if (fstat(l->dir, &st) || st.st_uid != geteuid() || (st.st_mode & 077))
-		goto fail;
-	l->lock = openat(l->dir, "lock", O_RDWR | O_CREAT | O_NOFOLLOW | O_CLOEXEC | O_NONBLOCK, 0600);
-	if (l->lock < 0 || fstat(l->lock, &st) || !S_ISREG(st.st_mode) ||
-	    st.st_uid != geteuid() || (st.st_mode & 077))
-		goto fail;
-	if (flock(l->lock, write_lock ? LOCK_EX : LOCK_SH))
-		goto fail;
-	/* After a crash a reader can be the first to reopen the vault. Do
-	 * not serve a partially applied batch. flock upgrade can race, so
-	 * recovery re-reads the journal once the exclusive lock is held. */
-	if (!write_lock) {
-		if (!fstatat(l->dir, PAIR_INTENT, &st, AT_SYMLINK_NOFOLLOW)) {
-			if (flock(l->lock, LOCK_EX))
-				goto fail;
-			write_lock = 1;
-		} else if (errno != ENOENT)
-			goto fail;
-	}
-	if (write_lock) {
-		int rc = audit_replay(l);
-		if (!rc)
-			rc = recover_pending(l);
-		if (!rc)
-			rc = recover_pair(l);
-		if (rc) {
-			close(l->lock);
-			close(l->dir);
-			return rc;
-		}
-	}
-	return 0;
-fail:
-	if (l->lock >= 0)
-		close(l->lock);
-	close(l->dir);
-	return 7;
-}
-static void leave(struct locked *l)
-{
-	close(l->lock);
-	close(l->dir);
-}
-/* Withdrawal invalidates work already in flight. The existing lock inode is
- * stable across processes. Empty legacy locks have all-zero generation. */
-static int transfer_generation(struct locked *l, unsigned char out[16], int renew)
-{
-	ssize_t n;
-	if (lseek(l->lock, 0, SEEK_SET) < 0)
-		return 7;
-	if (renew)
-		return xf_random(out, 16) || write_all(l->lock, out, 16) || fsync(l->lock) ? 7 : 0;
-	do {
-		n = read(l->lock, out, 16);
-	} while (n < 0 && errno == EINTR);
-	if (!n)
-		memset(out, 0, 16);
-	return n == 0 || n == 16 ? 0 : 7;
-}
-
-int xv_begin_transfer(struct xv_ctx *ctx, struct xv_transfer *transfer)
-{
-	struct locked l;
-	int rc = enter(&l, ctx, 0);
-	if (!rc) {
-		rc = transfer_generation(&l, transfer->generation, 0);
-		leave(&l);
-	}
-	if (!rc)
-		ctx->transfer = transfer;
-	return rc;
-}
-
-/* Atomic exchange requires matching volumes. Check the closest existing
- * parent, including mounts below the checkout, before requesting the body. */
-int xv_can_apply(const struct xv_ctx *c, const char *path)
-{
-	struct stat store, dest;
-	char buf[XV_PATH], *p, *next;
-	int fd, rc = 0;
-	if (!xv_path_ok(path) || stat(c->store, &store))
-		return 7;
-	fd = open(c->root, DIRFLAGS);
-	if (fd < 0)
-		return 7;
-	memcpy(buf, path, strlen(path) + 1);
-	for (p = buf; (next = strchr(p, '/')); p = next + 1) {
-		int child;
-		*next = 0;
-		child = openat(fd, p, DIRFLAGS);
-		if (child < 0) {
-			if (errno != ENOENT)
-				rc = 3;
-			break;
-		}
-		close(fd);
-		fd = child;
-	}
-	if (!rc && fstat(fd, &dest))
-		rc = 7;
-	if (!rc && dest.st_dev != store.st_dev) {
-		fputs("xfile: set XFILE_VAULT_DIR to an owner-only directory outside the checkout on the target filesystem for atomic materialization, or use --sealed-only\n", stderr);
-		rc = 7;
-	}
-	close(fd);
-	return rc;
-}
-
-static int timed_out(uint64_t expires)
-{
-	time_t now = time(NULL);
-	return now < 0 || (expires && (uint64_t)now >= expires);
-}
-static size_t encode_record(const struct record *r, unsigned char *p)
-{
-	unsigned char *s = p;
-	size_t len = strlen(r->item.path);
-	/* Only a newly opted-in local directory uses XVM3. XVM1/XVM2
-	 * cannot distinguish an ordinary registration from --local-only. */
-	memcpy(p, r->link_default ? "XVM3" : "XVM2", 4);
-	p += 4;
-	memcpy(p, r->item.share, 16);
-	p += 16;
-	memcpy(p, r->item.version, 16);
-	p += 16;
-	put64(p, r->item.epoch);
-	p += 8;
-	put64(p, r->item.expires);
-	p += 8;
-	put64(p, r->item.bytes);
-	p += 8;
-	*p++ = r->item.kind;
-	*p++ = r->item.received;
-	*p++ = r->has_applied;
-	*p++ = r->n;
-	memcpy(p, r->owner, 32);
-	p += 32;
-	memcpy(p, r->key, 32);
-	p += 32;
-	memcpy(p, r->digest, 32);
-	p += 32;
-	memcpy(p, r->applied, 32);
-	p += 32;
-	memcpy(p, r->acl, r->n * 32);
-	p += r->n * 32;
-	*p++ = r->nvia;
-	memcpy(p, r->via, r->nvia * 32);
-	p += r->nvia * 32;
-	memcpy(p, r->item.path, len + 1);
-	p += len + 1;
-	return (size_t)(p - s);
-}
-static int decode_record(struct record *r, const unsigned char *p, size_t n)
-{
-	const unsigned char *end = p + n;
-	int has_delegates;
-	memset(r, 0, sizeof(*r));
-	if (n < 193 || (memcmp(p, "XVM1", 4) && memcmp(p, "XVM2", 4) && memcmp(p, "XVM3", 4)))
-		return 6;
-	r->link_default = p[3] == '3';
-	has_delegates = p[3] != '1';
-	p += 4;
-	memcpy(r->item.share, p, 16);
-	p += 16;
-	memcpy(r->item.version, p, 16);
-	p += 16;
-	r->item.epoch = get64(p);
-	p += 8;
-	r->item.expires = get64(p);
-	p += 8;
-	r->item.bytes = get64(p);
-	p += 8;
-	r->item.kind = *p++;
-	r->item.received = *p++;
-	r->has_applied = *p++;
-	r->n = *p++;
-	if (r->n > XV_ACL || (r->item.kind != 'f' && r->item.kind != 'd') ||
-	    r->has_applied > 1 || r->item.received > 1 || (size_t)(end - p) < 129 + r->n * 32)
-		return 6;
-	memcpy(r->owner, p, 32);
-	memcpy(r->item.owner, p, 32);
-	p += 32;
-	memcpy(r->key, p, 32);
-	p += 32;
-	memcpy(r->digest, p, 32);
-	memcpy(r->item.digest, p, 32);
-	p += 32;
-	memcpy(r->applied, p, 32);
-	p += 32;
-	r->item.materialized = r->has_applied && !memcmp(r->applied, r->digest, 32);
-	memcpy(r->acl, p, r->n * 32);
-	p += r->n * 32;
-	if (has_delegates) {
-		r->nvia = *p++;
-		if (r->nvia > XV_ACL || (size_t)(end - p) < 1 + r->nvia * 32)
-			return 6;
-		memcpy(r->via, p, r->nvia * 32);
-		p += r->nvia * 32;
-	}
-	if (r->link_default && (r->item.received || r->item.kind != 'd' || r->n || r->nvia))
-		return 6;
-	if ((size_t)(end - p) > XV_PATH || end[-1] || memchr(p, 0, (size_t)(end - p - 1)) ||
-	    !xv_stored_path_ok((const char *)p))
-		return 6;
-	memcpy(r->item.path, p, (size_t)(end - p));
-	return 0;
-}
-static int meta_key(const struct locked *l, const unsigned char salt[32], unsigned char out[32])
-{
-	const char label[] = "Git XFile private item metadata v1";
-	return xf_hkdf(salt, 32, l->ctx->wrap, 32, label, sizeof(label) - 1, out, 32);
-}
-static int put_named(struct locked *l, const struct record *r, char type)
-{
-	char tmp[36], name[36];
-	unsigned char buf[XV_META], salt[32], key[32], tag[16], nonce[12] = { 0 };
-	size_t n = encode_record(r, buf);
-	int fd = -1, rc = 7;
-	objname(name, type, r->item.share);
-	if (newname(tmp, 't') || xf_random(salt, 32) || meta_key(l, salt, key) ||
-	    xf_seal(key, nonce, name, 34, buf, n, buf, tag))
-		goto out;
-	fd = openat(l->dir, tmp, O_EXCL | O_WRONLY | O_CREAT | O_CLOEXEC, 0600);
-	if (fd < 0)
-		goto out;
-	if (!write_all(fd, salt, 32) && !write_all(fd, buf, n) && !write_all(fd, tag, 16) &&
-	    !fsync(fd) && !renameat(l->dir, tmp, l->dir, name))
-		rc = fsync(l->dir) ? 7 : 0;
-	close(fd);
-	unlinkat(l->dir, tmp, 0);
-out:
-	xf_wipe(key, sizeof(key));
-	xf_wipe(buf, sizeof(buf));
-	return rc;
-}
-static int get_record(struct locked *l, const char *name, struct record *r)
-{
-	unsigned char buf[XV_META], salt[32], key[32], tag[16], nonce[12] = { 0 };
-	struct stat st;
-	int fd = openat(l->dir, name, FILEFLAGS), rc = 6;
-	if (fd < 0)
-		return errno == ENOENT ? 5 : 7;
-	if (fstat(fd, &st) || !S_ISREG(st.st_mode) || st.st_size < 48 || st.st_size > (off_t)(sizeof(buf) + 48))
-		goto out;
-	{
-		size_t n = (size_t)st.st_size - 48;
-		if (read_all(fd, salt, 32) || read_all(fd, buf, n) || read_all(fd, tag, 16) ||
-		    !eof(fd) || meta_key(l, salt, key) || xf_open(key, nonce, name, 34, buf, n, tag, buf))
-			goto out;
-		rc = decode_record(r, buf, n);
-		if (!rc) {
-			char actual[36];
-			objname(actual, *name, r->item.share);
-			if (strcmp(actual, name))
-				rc = 6;
-		}
-	}
-out:
-	close(fd);
-	xf_wipe(key, sizeof(key));
-	xf_wipe(buf, sizeof(buf));
-	return rc;
-}
-static void record_digest(const struct record *r, unsigned char out[32])
-{
-	unsigned char buf[XV_META];
-	size_t len = encode_record(r, buf);
-	xf_sha256(buf, len, out);
-	xf_wipe(buf, len);
-}
-static int audit_probe(void *arg, unsigned char mode, const struct xv_event *event,
-		       unsigned char digest[32], int *present)
-{
-	struct locked *l = arg;
-	char name[36];
-	if (mode == 'G') {
-		struct stat st;
-		objname(name, 'v', event->version);
-		*present = !fstatat(l->dir, name, &st, AT_SYMLINK_NOFOLLOW);
-		return *present || errno == ENOENT ? 0 : 7;
-	} else {
-		struct record r;
-		int rc;
-		objname(name, 'm', event->share);
-		rc = get_record(l, name, &r);
-		*present = !rc;
-		if (!rc)
-			record_digest(&r, digest);
-		xf_wipe(&r, sizeof(r));
-		return rc == 5 ? 0 : rc;
-	}
-}
-static int audit_replay(struct locked *l)
-{
-	return xfa_recover(l->dir, l->ctx->wrap, audit_probe, l);
-}
-static int audit_begin(struct locked *l, const struct record *r, const char *operation,
-		       unsigned char mode, unsigned changes, const unsigned char desired[32])
-{
-	struct xv_event e;
-	int rc;
-	memset(&e, 0, sizeof(e));
-	memcpy(e.operation, operation, strlen(operation) + 1);
-	memcpy(e.path, r->item.path, strlen(r->item.path) + 1);
-	memcpy(e.share, r->item.share, 16);
-	memcpy(e.version, r->item.version, 16);
-	e.epoch = r->item.epoch;
-	e.changes = changes;
-	e.recipients = r->n;
-	e.delegates = r->nvia;
-	memcpy(e.acl, r->acl, r->n * 32);
-	memcpy(e.via, r->via, r->nvia * 32);
-	rc = xfa_prepare(l->dir, l->ctx->wrap, mode, desired, &e);
-	xf_wipe(&e, sizeof(e));
-	return rc;
-}
-static int put_record(struct locked *l, const struct record *r)
-{
-	struct record old;
-	char name[36];
-	unsigned char desired[32], before[32];
-	unsigned changes = 0;
-	int rc, exists;
-	const char *operation;
-	objname(name, 'm', r->item.share);
-	rc = get_record(l, name, &old);
-	exists = !rc;
-	if (rc && rc != 5)
-		goto out;
-	record_digest(r, desired);
-	if (exists) {
-		record_digest(&old, before);
-		if (!memcmp(desired, before, 32)) {
-			rc = 0;
-			goto out;
-		}
-	}
-	if (!exists || memcmp(old.item.version, r->item.version, 16))
-		changes |= XV_AUDIT_CONTENT;
-	if ((!exists && (r->n || r->link_default)) ||
-	    (exists && (old.link_default != r->link_default || old.n != r->n || memcmp(old.acl, r->acl, r->n * 32))))
-		changes |= XV_AUDIT_ACL;
-	if ((!exists && r->nvia) || (exists && (old.nvia != r->nvia || memcmp(old.via, r->via, r->nvia * 32))))
-		changes |= XV_AUDIT_DELEGATES;
-	if ((!exists && r->item.expires) || (exists && old.item.expires != r->item.expires))
-		changes |= XV_AUDIT_TTL;
-	if (r->has_applied && (!exists || !old.has_applied || memcmp(old.applied, r->applied, 32)))
-		changes |= XV_AUDIT_APPLIED;
-	if (r->item.received)
-		operation = changes & XV_AUDIT_APPLIED ? "materialize" : "receive-sealed";
-	else if (!exists)
-		operation = "publish";
-	else
-		operation = changes & XV_AUDIT_CONTENT ? "publish-version" : "change-policy";
-	rc = audit_begin(l, r, operation, 'M', changes, desired);
-	if (!rc) {
-		int mutated = put_named(l, r, 'm');
-		rc = audit_replay(l);
-		if (!rc)
-			rc = mutated;
-	}
-out:
-	xf_wipe(&old, sizeof(old));
-	xf_wipe(before, sizeof(before));
-	xf_wipe(desired, sizeof(desired));
-	return rc;
-}
-int xv_audit(const struct xv_ctx *c, xv_event_cb fn, void *arg)
-{
-	struct locked l;
-	int rc = enter(&l, c, 1);
-	if (!rc) {
-		rc = xfa_read(l.dir, c->wrap, fn, arg);
-		leave(&l);
-	}
-	return rc;
-}
-
-static int valid_name(const char *s, char type)
-{
-	return strlen(s) == 34 && s[0] == type && s[1] == '-' && strspn(s + 2, "0123456789abcdef") == 32;
-}
-typedef int (*walk_record)(struct locked *, const char *, struct record *, void *);
-static int records(struct locked *l, walk_record fn, void *arg)
-{
-	int fd = openat(l->dir, ".", DIRFLAGS), rc = 0;
-	DIR *dir;
-	struct dirent *e;
-	if (fd < 0)
-		return 7;
-	dir = fdopendir(fd);
-	if (!dir) {
-		close(fd);
-		return 7;
-	}
-	for (;;) {
-		struct record r;
-		errno = 0;
-		e = readdir(dir);
-		if (!e) {
-			if (errno)
-				rc = 7;
-			break;
-		}
-		if (!valid_name(e->d_name, 'm'))
-			continue;
-		rc = get_record(l, e->d_name, &r);
-		if (!rc)
-			rc = fn(l, e->d_name, &r, arg);
-		xf_wipe(&r, sizeof(r));
-		if (rc)
-			break;
-	}
-	closedir(dir);
-	return rc;
-}
-static int visible(const struct xv_ctx *ctx, const struct record *r, const unsigned char *peer)
-{
-	unsigned i;
-	if (!peer)
-		return 1;
-	if (r->item.received || timed_out(r->item.expires))
-		return 0;
-	if (ctx->link) {
-		const struct xv_link_grant *link = ctx->link;
-		if (memcmp(peer, link->peer, 32))
-			return 0;
-		if (r->item.kind == 'f' && (link->count != 1 || !link->file_recipient ||
-					    memcmp(peer, link->file_recipient, 32)))
-			return 0;
-		/* An explicit group publication names an immutable record. A new
-		 * version, an ACL change, expiry or withdrawal invalidates it. */
-		for (size_t j = 0; j < link->count; j++) {
-			const struct xv_item *offer = &link->offers[j];
-			if (offer->kind == r->item.kind && offer->epoch == r->item.epoch &&
-			    !memcmp(offer->share, r->item.share, 16) &&
-			    !memcmp(offer->version, r->item.version, 16))
-				return 1;
-		}
-		if (link->count)
-			return 0;
-	}
-	for (i = 0; i < r->n; i++)
-		if (!memcmp(r->acl[i], peer, 32))
-			return 1;
-	return 0;
-}
-struct list_arg {
-	const unsigned char *peer;
-	xv_cb cb;
-	void *data;
-	int default_only;
-};
-static int list_record(struct locked *l, const char *name, struct record *r, void *arg)
-{
-	struct list_arg *a = arg;
-	(void)l;
-	(void)name;
-	if ((a->default_only && !r->link_default) || !visible(l->ctx, r, a->peer))
-		return 0;
-	return a->cb(&r->item, a->data);
-}
-static int list_items(const struct xv_ctx *c, const unsigned char *peer, xv_cb fn, void *arg,
-		      int default_only)
-{
-	struct locked l;
-	struct list_arg a = { peer, fn, arg, default_only };
-	int rc = enter(&l, c, 0);
-	if (rc)
-		return rc;
-	rc = records(&l, list_record, &a);
-	leave(&l);
-	return rc;
-}
-int xv_list(const struct xv_ctx *c, const unsigned char *peer, xv_cb fn, void *arg)
-{
-	return list_items(c, peer, fn, arg, 0);
-}
-
-int xv_list_linkable(const struct xv_ctx *c, xv_cb fn, void *arg)
-{
-	return list_items(c, NULL, fn, arg, 1);
-}
-/* A catalog is encrypted under one key. Verify its selected records by
- * authenticated share ID before a new reader receives that key. No scan of
- * the worktree, payloads, or unrelated registrations is necessary. */
-int xv_check_publication(const struct xv_ctx *c, const struct xv_item *items, size_t nr)
-{
-	struct locked l;
-	struct record r;
-	uint64_t earliest = 0;
-	size_t i;
-	int rc;
-
-	if (!items || !nr || nr > XV_PAIR_MAX)
-		return 3;
-	rc = enter(&l, c, 0);
-	if (rc)
-		return rc;
-	for (i = 0; i < nr; i++) {
-		const struct xv_item *expected = &items[i];
-		char name[36];
-		objname(name, 'm', expected->share);
-		rc = get_record(&l, name, &r);
-		if (rc == 5) /* withdrawn */
-			rc = 3;
-		if (rc)
-			break;
-		if (r.item.received || r.item.kind != expected->kind ||
-		    r.item.epoch != expected->epoch ||
-		    memcmp(r.item.version, expected->version, sizeof(expected->version)) ||
-		    memcmp(r.item.digest, expected->digest, sizeof(expected->digest)) ||
-		    strcmp(r.item.path, expected->path)) {
-			rc = 3;
-			break;
-		}
-		if (r.item.expires && (!earliest || r.item.expires < earliest))
-			earliest = r.item.expires;
-	}
-	if (!rc && timed_out(earliest))
-		rc = 3;
-	xf_wipe(&r, sizeof(r));
-	leave(&l);
-	return rc;
-}
-struct lookup {
-	const char *path;
-	struct record *out;
-	int found, overlap;
-};
-static int lookup_record(struct locked *l, const char *name, struct record *r, void *arg)
-{
-	struct lookup *a = arg;
-	(void)l;
-	(void)name;
-	if (!strcmp(a->path, r->item.path)) {
-		if (a->found)
-			return 6;
-		*a->out = *r;
-		a->found = 1;
-	} else if (xfu_overlap(a->path, r->item.path))
-		a->overlap = 1;
-	return 0;
-}
-static int lookup(struct locked *l, const char *path, struct record *r, int *found)
-{
-	struct lookup a = { path, r, 0, 0 };
-	int rc = records(l, lookup_record, &a);
-	*found = a.found;
-	return rc ? rc : (a.overlap ? 3 : 0);
-}
-/* Object stream. AAD binds role, length, sequence number and both identifiers.
- * Entries and body chunks use separate domain-derived keys. */
-struct manifest {
-	unsigned char *p;
-	size_t n, cap, entries, blocks;
-	char path[XV_PATH];
-	int executable, pending;
-	uint64_t size;
-	struct xf_sha256_ctx file_hash;
-};
-static int append_json(struct manifest *j, const void *buf, size_t n)
-{
-	if (n > XV_MAX_MANIFEST - j->n)
-		return 2;
-	if (j->n + n > j->cap) {
-		unsigned char *p;
-		size_t cap = j->cap ? j->cap * 2 : 512;
-		while (cap < j->n + n)
-			cap *= 2;
-		p = realloc(j->p, cap);
-		if (!p)
-			return 7;
-		j->p = p;
-		j->cap = cap;
-	}
-	memcpy(j->p + j->n, buf, n);
-	j->n += n;
-	return 0;
-}
-static int json_text(struct manifest *j, const char *s)
-{
-	return append_json(j, s, strlen(s));
-}
-static int json_hex(struct manifest *j, const unsigned char digest[32])
-{
-	static const char hex[] = "0123456789abcdef";
-	unsigned char s[64];
-	unsigned i;
-	for (i = 0; i < 32; i++) {
-		s[2 * i] = hex[digest[i] >> 4];
-		s[2 * i + 1] = hex[digest[i] & 15];
-	}
-	return append_json(j, s, sizeof(s));
-}
-static int json_num(struct manifest *j, uint64_t num)
-{
-	char buf[32];
-	int n = snprintf(buf, sizeof(buf), "%llu", (unsigned long long)num);
-	return n < 0 || (size_t)n >= sizeof(buf) ? 7 : append_json(j, buf, (size_t)n);
-}
-/* Paths have already passed xv_path_ok: no quote, backslash or control code.
- * Therefore all path bytes are emitted verbatim as UTF-8 JSON strings. */
-static int json_file_end(struct manifest *j)
-{
-	unsigned char digest[32];
-	int rc;
-	if (!j->pending)
-		return 0;
-	j->pending = 0;
-	xf_sha256_final(&j->file_hash, digest);
-	rc = json_text(j, j->executable ? "],\"executable\":true,\"path\":\"" : "],\"executable\":false,\"path\":\"");
-	if (!rc)
-		rc = json_text(j, j->path);
-	if (!rc)
-		rc = json_text(j, "\",\"sha256\":\"");
-	if (!rc)
-		rc = json_hex(j, digest);
-	if (!rc)
-		rc = json_text(j, "\",\"size\":");
-	if (!rc)
-		rc = json_num(j, j->size);
-	if (!rc)
-		rc = json_text(j, ",\"type\":\"file\"}");
-	return rc;
-}
-static int json_entry(struct manifest *j, const char *path, char kind, int executable, uint64_t size)
-{
-	int rc = json_file_end(j);
-	if (!rc)
-		rc = json_text(j, j->entries++ ? "," : "{\"entries\":[");
-	if (rc)
-		return rc;
-	if (kind == 'd') {
-		rc = json_text(j, "{\"path\":\"");
-		if (!rc)
-			rc = json_text(j, path);
-		if (!rc)
-			rc = json_text(j, "\",\"type\":\"directory\"}");
-		return rc;
-	}
-	memcpy(j->path, path, strlen(path) + 1);
-	j->size = size;
-	j->executable = executable;
-	j->blocks = 0;
-	j->pending = 1;
-	xf_sha256_init(&j->file_hash);
-	return json_text(j, "{\"blocks\":[");
-}
-static int json_block(struct manifest *j, uint32_t n, const unsigned char digest[32], const unsigned char cipher[32])
-{
-	int rc = json_text(j, j->blocks++ ? ",{\"cipherSha256\":\"" : "{\"cipherSha256\":\"");
-	if (!rc)
-		rc = json_hex(j, cipher);
-	if (!rc)
-		rc = json_text(j, "\",\"sha256\":\"");
-	if (!rc)
-		rc = json_hex(j, digest);
-	if (!rc)
-		rc = json_text(j, "\",\"size\":");
-	if (!rc)
-		rc = json_num(j, n);
-	if (!rc)
-		rc = json_text(j, "}");
-	return rc;
-}
-static int json_end(struct manifest *j, const char *root, char kind)
-{
-	int rc = json_file_end(j);
-	if (!rc)
-		rc = json_text(j, kind == 'd' ? "],\"kind\":\"directory\",\"rootName\":\"" :
-						"],\"kind\":\"file\",\"rootName\":\"");
-	if (!rc)
-		rc = json_text(j, root);
-	if (!rc)
-		rc = json_text(j, "\",\"v\":1}");
-	return rc;
-}
-static void cipher_digest(const unsigned char *cipher, size_t n, const unsigned char tag[16], unsigned char out[32])
-{
-	struct xf_sha256_ctx sha;
-	xf_sha256_init(&sha);
-	xf_sha256_update(&sha, cipher, n);
-	xf_sha256_update(&sha, tag, 16);
-	xf_sha256_final(&sha, out);
-}
-
-struct stream {
-	int fd;
-	unsigned char *buf, dk[32], mk[32], id[32];
-	uint64_t seq, bytes;
-	uint32_t count, metadata;
-	struct xf_sha256_ctx sha;
-	struct manifest json;
-	unsigned char cipher[32];
-};
-static int stream_init(struct stream *s, int fd, const struct record *r)
-{
-	memset(s, 0, sizeof(*s));
-	s->fd = fd;
-	memcpy(s->id, r->item.share, 16);
-	memcpy(s->id + 16, r->item.version, 16);
-	s->buf = malloc(XV_CHUNK);
-	if (!s->buf)
-		return 7;
-	xf_sha256_init(&s->sha);
-	if (xf_hkdf(s->id, sizeof(s->id), r->key, 32, "XFile:v1:manifest", 17, s->mk, 32) ||
-	    xf_hkdf(s->id, sizeof(s->id), r->key, 32, "XFile:v1:contents", 17, s->dk, 32)) {
-		free(s->buf);
-		return 7;
-	}
-	return 0;
-}
-static void stream_clear(struct stream *s)
-{
-	if (s->json.p) {
-		xf_wipe(s->json.p, s->json.n);
-		free(s->json.p);
-	}
-	xf_wipe(s->buf, XV_CHUNK);
-	free(s->buf);
-	xf_wipe(s, sizeof(*s));
-}
-static void frame_params(struct stream *s, unsigned char type, uint32_t n, unsigned char ad[50], unsigned char nonce[12])
-{
-	ad[0] = 1;
-	memcpy(ad + 1, s->id, 32);
-	ad[33] = type;
-	put64(ad + 34, s->seq);
-	put32(ad + 42, n);
-	memcpy(ad + 46, "XFO1", 4);
-	memset(nonce, 0, 4);
-	put64(nonce + 4, s->seq++);
-}
-static int hash_frame(struct stream *s, unsigned char type, uint32_t n)
-{
-	unsigned char h[5];
-	h[0] = type;
-	if (type == 'E') {
-		unsigned char normalized[XV_PATH * 4];
-		size_t bytes;
-		if (n < 10 || xfu_nfd_path(s->buf + 10, n - 10, normalized, sizeof(normalized), &bytes))
-			return 6;
-		put32(h + 1, (uint32_t)(10 + bytes));
-		xf_sha256_update(&s->sha, h, 5);
-		xf_sha256_update(&s->sha, s->buf, 10);
-		xf_sha256_update(&s->sha, normalized, bytes);
-	} else {
-		put32(h + 1, n);
-		xf_sha256_update(&s->sha, h, 5);
-		xf_sha256_update(&s->sha, s->buf, n);
-	}
-	return 0;
-}
-static int emit(struct stream *s, unsigned char type, uint32_t n)
-{
-	unsigned char h[5], ad[50], nonce[12], tag[16];
-	if ((type == 'E' || type == 'B') && hash_frame(s, type, n))
-		return 6;
-	if (s->fd < 0)
-		return 0;
-	h[0] = type;
-	put32(h + 1, n);
-	frame_params(s, type, n, ad, nonce);
-	if (xf_seal(type == 'B' ? s->dk : s->mk, nonce, ad, sizeof(ad), s->buf, n, s->buf, tag))
-		return 7;
-	if (type == 'B')
-		cipher_digest(s->buf, n, tag, s->cipher);
-	if (write_all(s->fd, h, 5) || write_all(s->fd, s->buf, n) || write_all(s->fd, tag, 16))
-		return 7;
-	return 0;
-}
-static int take_frame(struct stream *s, unsigned char *type, uint32_t *n)
-{
-	unsigned char h[5], ad[50], nonce[12], tag[16];
-	if (read_all(s->fd, h, 5))
-		return 6;
-	*type = h[0];
-	*n = get32(h + 1);
-	if (*n > XV_CHUNK || (*type == 'E' && (*n < 10 || *n >= 10 + XV_PATH)) ||
-	    (*type == 'Z' && *n != 32) || (*type != 'E' && *type != 'M' && *type != 'Z' && *type != 'B'))
-		return 6;
-	frame_params(s, *type, *n, ad, nonce);
-	if (read_all(s->fd, s->buf, *n) || read_all(s->fd, tag, 16))
-		return 6;
-	if (*type == 'B')
-		cipher_digest(s->buf, *n, tag, s->cipher);
-	if (xf_open(*type == 'B' ? s->dk : s->mk, nonce, ad, sizeof(ad), s->buf, *n, tag, s->buf))
-		return 6;
-	if ((*type == 'B' || *type == 'E') && hash_frame(s, *type, *n))
-		return 6;
-	return 0;
-}
-struct names {
-	char **v;
-	size_t n;
-};
-static int compare_name(const void *a, const void *b)
-{
-	return xfu_cmp_path(*(const char *const *)a, *(const char *const *)b);
-}
-static void free_names(struct names *names)
-{
-	size_t i;
-	for (i = 0; i < names->n; i++)
-		free(names->v[i]);
-	free(names->v);
-}
-static int child_names(int fd, struct names *names)
-{
-	struct dirent *e;
-	int clone = openat(fd, ".", DIRFLAGS), rc = 0;
-	DIR *d;
-	size_t cap = 0, bytes = 0, i;
-	memset(names, 0, sizeof(*names));
-	if (clone < 0)
-		return 7;
-	d = fdopendir(clone);
-	if (!d) {
-		close(clone);
-		return 7;
-	}
-	for (;;) {
-		size_t n;
-		errno = 0;
-		e = readdir(d);
-		if (!e) {
-			if (errno)
-				rc = 7;
-			break;
-		}
-		if (!strcmp(e->d_name, ".") || !strcmp(e->d_name, ".."))
-			continue;
-		n = strlen(e->d_name);
-		if (!xfu_valid_component(e->d_name, n) ||
-		    (bytes += n + 1) > XV_MAX_MANIFEST || names->n >= XV_MAX_ITEMS) {
-			rc = 2;
-			break;
-		}
-		if (names->n == cap) {
-			char **v;
-			cap = cap ? cap * 2 : 16;
-			v = realloc(names->v, cap * sizeof(*v));
-			if (!v) {
-				rc = 7;
-				break;
-			}
-			names->v = v;
-		}
-		names->v[names->n] = strdup(e->d_name);
-		if (!names->v[names->n]) {
-			rc = 7;
-			break;
-		}
-		names->n++;
-	}
-	closedir(d);
-	if (!rc && names->n > 1) {
-		QSORT(names->v, names->n, compare_name);
-		for (i = 1; i < names->n; i++)
-			if (!xfu_cmp_path(names->v[i - 1], names->v[i])) {
-				rc = 3;
-				break;
-			}
-	}
-	if (rc)
-		free_names(names);
-	return rc;
-}
-static int same_stat(const struct stat *a, const struct stat *b)
-{
-#ifdef __APPLE__
-# define XF_MTIME st_mtimespec
-# define XF_CTIME st_ctimespec
-#else
-# define XF_MTIME st_mtim
-# define XF_CTIME st_ctim
-#endif
-	return a->st_ino == b->st_ino && a->st_dev == b->st_dev && a->st_mode == b->st_mode &&
-	       a->st_size == b->st_size && a->XF_MTIME.tv_sec == b->XF_MTIME.tv_sec &&
-	       a->XF_MTIME.tv_nsec == b->XF_MTIME.tv_nsec && a->XF_CTIME.tv_sec == b->XF_CTIME.tv_sec &&
-	       a->XF_CTIME.tv_nsec == b->XF_CTIME.tv_nsec;
-}
-static int scan_node(struct stream *s, int parent, const char *leaf, char *rel, size_t off, unsigned depth, char *kind)
-{
-	struct stat before, after, named;
-	char type;
-	size_t n = 10 + off;
-	uint64_t size;
-	int fd, rc;
-	if (depth > 128 || off >= XV_PATH || ++s->count > XV_MAX_ITEMS ||
-	    (s->metadata += (uint32_t)n) > XV_MAX_MANIFEST)
-		return 2;
-	if (fstatat(parent, leaf, &named, AT_SYMLINK_NOFOLLOW))
-		return 7;
-	if (!S_ISREG(named.st_mode) && !S_ISDIR(named.st_mode))
-		return 2;
-	fd = openat(parent, leaf, S_ISDIR(named.st_mode) ? DIRFLAGS : FILEFLAGS);
-	if (fd < 0)
-		return 7;
-	if (fstat(fd, &before) || !same_stat(&named, &before)) {
-		rc = 3;
-		goto out;
-	}
-	type = S_ISREG(before.st_mode) ? 'f' : 'd';
-	size = type == 'd' ? 0 : (uint64_t)before.st_size;
-	if (kind)
-		*kind = type;
-	if (size > XV_MAX_FILE || s->bytes > XV_MAX_TREE - size) {
-		rc = 2;
-		goto out;
-	}
-	s->bytes += size;
-	s->buf[0] = type;
-	s->buf[1] = type == 'f' && (before.st_mode & 0111) ? 1 : 0;
-	put64(s->buf + 2, size);
-	memcpy(s->buf + 10, rel, off);
-	if (s->fd >= 0) {
-		rc = json_entry(&s->json, rel, type, s->buf[1], size);
-		if (rc)
-			goto out;
-	}
-	rc = emit(s, 'E', (uint32_t)n);
-	if (rc)
-		goto out;
-	if (type == 'f') {
-		while (size) {
-			unsigned char plain[32];
-			uint32_t block = size > XV_CHUNK ? XV_CHUNK : (uint32_t)size;
-			if (read_all(fd, s->buf, block)) {
-				rc = 3;
-				goto out;
-			}
-			if (s->fd >= 0) {
-				xf_sha256(s->buf, block, plain);
-				xf_sha256_update(&s->json.file_hash, s->buf, block);
-			}
-			rc = emit(s, 'B', block);
-			if (!rc && s->fd >= 0)
-				rc = json_block(&s->json, block, plain, s->cipher);
-			if (rc)
-				goto out;
-			size -= block;
-		}
-		if (!eof(fd)) {
-			rc = 3;
-			goto out;
-		}
-	} else {
-		struct names names;
-		size_t i;
-		rc = child_names(fd, &names);
-		if (rc)
-			goto out;
-		for (i = 0; i < names.n; i++) {
-			size_t start = off + (off ? 1 : 0), len = strlen(names.v[i]);
-			if (start + len >= XV_PATH) {
-				rc = 2;
-				break;
-			}
-			if (off)
-				rel[off] = '/';
-			memcpy(rel + start, names.v[i], len + 1);
-			rc = scan_node(s, fd, names.v[i], rel, start + len, depth + 1, NULL);
-			rel[off] = 0;
-			if (rc)
-				break;
-		}
-		free_names(&names);
-	}
-	if (!rc && (fstat(fd, &after) || !same_stat(&before, &after) ||
-		    fstatat(parent, leaf, &after, AT_SYMLINK_NOFOLLOW) || !same_stat(&before, &after)))
-		rc = 3;
-out:
-	close(fd);
-	return rc;
-}
-static int snapshot(int parent, const char *leaf, struct record *r, int fd, unsigned char digest[32], char *kind, uint64_t *bytes)
-{
-	struct stream s;
-	char path[XV_PATH] = { 0 };
-	int rc = stream_init(&s, fd, r);
-	if (rc)
-		return rc;
-	rc = scan_node(&s, parent, leaf, path, 0, 0, kind);
-	if (!rc && fd >= 0) {
-		size_t off = 0;
-		rc = json_end(&s.json, r->item.path, *kind);
-		while (!rc && off < s.json.n) {
-			uint32_t n = s.json.n - off > XV_CHUNK ? XV_CHUNK : (uint32_t)(s.json.n - off);
-			memcpy(s.buf, s.json.p + off, n);
-			rc = emit(&s, 'M', n);
-			off += n;
-		}
-	}
-	if (!rc) {
-		xf_sha256_final(&s.sha, digest);
-		memcpy(s.buf, digest, 32);
-		rc = emit(&s, 'Z', 32);
-		*bytes = s.bytes;
-	}
-	stream_clear(&s);
-	return rc;
-}
-int xv_preview(const struct xv_ctx *c, const char *path, struct xv_summary *stats)
-{
-	struct record placeholder = { 0 };
-	struct stream stream;
-	char rel[XV_PATH] = { 0 }, leaf[256], kind;
-	int root, parent, rc;
-	if (!xv_path_ok(path))
-		return 2;
-	root = open(c->root, DIRFLAGS);
-	if (root < 0)
-		return 7;
-	parent = parent_at(root, path, 0, leaf);
-	close(root);
-	if (parent < 0)
-		return 7;
-	rc = stream_init(&stream, -1, &placeholder);
-	if (!rc) {
-		rc = scan_node(&stream, parent, leaf, rel, 0, 0, &kind);
-		if (!rc) {
-			stats->entries = stream.count;
-			stats->bytes = stream.bytes;
-		}
-		stream_clear(&stream);
-	}
-	close(parent);
-	return rc;
-}
-static int key_in(const unsigned char keys[][32], size_t n, const unsigned char key[32])
-{
-	size_t i;
-	for (i = 0; i < n; i++)
-		if (!memcmp(keys[i], key, 32))
-			return 1;
-	return 0;
-}
-static int key_cmp(const void *a, const void *b)
-{
-	return memcmp(a, b, 32);
-}
-static size_t canonical_keys(unsigned char a[][32], size_t n)
-{
-	size_t i, w = 0;
-	QSORT(a, n, key_cmp);
-	for (i = 0; i < n; i++) {
-		if (!w || memcmp(a[i], a[w - 1], 32)) {
-			if (w != i)
-				memcpy(a[w], a[i], 32);
-			w++;
-		}
-	}
-	return w;
-}
-/* The durable intent is the commit point. Each record and its audit event
- * can then be replayed exactly once. Readers never see a subset of grants. */
-static int recover_pair(struct locked *l)
-{
-	struct record r;
-	unsigned char *intent = NULL;
-	size_t size = 0, off;
-	int rc = xfa_open_blob(l->dir, l->ctx->wrap, PAIR_INTENT,
-			       PAIR_HEADER + PAIR_ENTRY * XV_PAIR_MAX, &intent, &size);
-	if (rc == 5)
-		return 0;
-	if (rc)
-		return rc;
-	if (size <= PAIR_HEADER || (size - PAIR_HEADER) % PAIR_ENTRY || memcmp(intent, "XPG1", 4)) {
-		rc = 6;
-		goto out;
-	}
-	for (off = PAIR_HEADER; off < size; off += PAIR_ENTRY) {
-		const unsigned char *row = intent + off;
-		uint64_t epoch = get64(row + 32);
-		char file[36];
-		objname(file, 'm', row);
-		rc = get_record(l, file, &r);
-		if (rc)
-			goto out;
-		if (r.item.received || r.item.kind != 'd' || memcmp(r.item.version, row + 16, 16) ||
-		    epoch == UINT64_MAX) {
-			rc = 6;
-			goto out;
-		}
-		if (r.item.epoch == epoch + 1 &&
-		    key_in((const unsigned char (*)[32])r.acl, r.n, intent + 4))
-			continue;
-		if (r.item.epoch != epoch || r.n >= XV_ACL ||
-		    key_in((const unsigned char (*)[32])r.acl, r.n, intent + 4)) {
-			rc = 6;
-			goto out;
-		}
-		r.link_default = 0;
-		memcpy(r.acl[r.n++], intent + 4, 32);
-		canonical_keys(r.acl, r.n);
-		r.item.epoch++;
-		rc = put_record(l, &r);
-		if (rc)
-			goto out;
-	}
-	if (unlinkat(l->dir, PAIR_INTENT, 0) || fsync(l->dir))
-		rc = 7;
-out:
-	xf_wipe(&r, sizeof(r));
-	xf_wipe(intent, size);
-	free(intent);
-	return rc;
-}
-
-int xv_pair_grant(const struct xv_ctx *ctx, const struct xv_item *offers, size_t count,
-		  const unsigned char pub[32])
-{
-	unsigned char intent[PAIR_HEADER + PAIR_ENTRY * XV_PAIR_MAX];
-	struct locked l;
-	struct record r;
-	size_t size = PAIR_HEADER, i;
-	int rc;
-	if (!offers || !count || count > XV_PAIR_MAX || !pub)
-		return 2;
-	rc = enter(&l, ctx, 1);
-	if (rc)
-		return rc;
-	memcpy(intent, "XPG1", 4);
-	memcpy(intent + 4, pub, 32);
-	for (i = 0; i < count; i++) {
-		const struct xv_item *offer = &offers[i];
-		char name[36];
-		size_t j;
-		objname(name, 'm', offer->share);
-		rc = get_record(&l, name, &r);
-		if (rc)
-			goto out;
-		if (r.item.kind != 'd' || r.item.received || timed_out(r.item.expires) ||
-		    strcmp(r.item.path, offer->path) || memcmp(r.item.version, offer->version, 16)) {
-			rc = 3;
-			goto out;
-		}
-		for (j = 0; j < i; j++)
-			if (!memcmp(offer->share, offers[j].share, 16)) {
-				rc = 2;
-				goto out;
-			}
-		if (key_in((const unsigned char (*)[32])r.acl, r.n, pub))
-			continue; /* Already authorized. No write, epoch or audit event. */
-		if (r.item.epoch != offer->epoch || r.n == XV_ACL || r.item.epoch == UINT64_MAX) {
-			rc = 3;
-			goto out;
-		}
-		memcpy(intent + size, offer->share, 16);
-		memcpy(intent + size + 16, offer->version, 16);
-		put64(intent + size + 32, offer->epoch);
-		size += PAIR_ENTRY;
-	}
-	if (size != PAIR_HEADER) {
-		rc = xfa_save_blob(l.dir, ctx->wrap, PAIR_INTENT, intent, size);
-		if (!rc)
-			rc = recover_pair(&l);
-	}
-out:
-	leave(&l);
-	xf_wipe(intent, sizeof(intent));
-	xf_wipe(&r, sizeof(r));
-	return rc;
-}
-
-int xv_add_via(const struct xv_ctx *c, const char *path, const unsigned char (*acl)[32], size_t n,
-	       int replace_acl, uint64_t expires, int set_expiry, int dry_run,
-	       const unsigned char (*via)[32], size_t nvia, int replace_via)
-{
-	struct locked l;
-	struct record r, old;
-	unsigned char second[32];
-	char obj[36] = { 0 }, oldobj[36], leaf[256], kind;
-	uint64_t bytes;
-	int rc, found = 0, root = -1, parent = -1, fd = -1, created = 0, committed = 0;
-	memset(&r, 0, sizeof(r));
-	memset(&old, 0, sizeof(old));
-	if (!xv_path_ok(path) || n > XV_ACL || (n && !acl) || nvia > XV_ACL || (nvia && !via))
-		return 2;
-	rc = enter(&l, c, 1);
-	if (rc)
-		return rc;
-	rc = lookup(&l, path, &old, &found);
-	if (rc)
-		goto out;
-	if (found && old.item.received) {
-		rc = 3;
-		goto out;
-	}
-	root = open(c->root, DIRFLAGS);
-	if (root < 0 || (parent = parent_at(root, path, 0, leaf)) < 0) {
-		rc = 7;
-		goto out;
-	}
-	if (found)
-		r = old;
-	else if (xf_random(r.item.share, 16)) {
-		rc = 7;
-		goto out;
-	}
-	if (!found) {
-		struct record check;
-		char m[36];
-		objname(m, 'm', r.item.share);
-		rc = get_record(&l, m, &check);
-		xf_wipe(&check, sizeof(check));
-		if (rc != 5) {
-			rc = rc ? rc : 7;
-			goto out;
-		}
-	}
-	rc = 7;
-	if (xf_random(r.item.version, 16) || xf_random(r.key, 32))
-		goto out;
-	memcpy(r.item.path, path, strlen(path) + 1);
-	if (replace_acl) {
-		memset(r.acl, 0, sizeof(r.acl));
-		if (n)
-			memcpy(r.acl, acl, n * 32);
-		r.n = (unsigned)canonical_keys(r.acl, n);
-	}
-	if (replace_via) {
-		size_t i;
-		for (i = 0; i < nvia; i++)
-			if (!key_in((const unsigned char(*)[32])r.acl, r.n, via[i])) {
-				rc = 2;
-				goto out;
-			}
-		if (nvia)
-			memcpy(r.via, via, nvia * 32);
-		r.nvia = (unsigned)canonical_keys(r.via, nvia);
-	} else if (replace_acl) {
-		unsigned i, w = 0;
-		for (i = 0; i < r.nvia; i++)
-			if (key_in((const unsigned char(*)[32])r.acl, r.n, r.via[i])) {
-				if (w != i)
-					memcpy(r.via[w], r.via[i], 32);
-				w++;
-			}
-		r.nvia = w;
-	}
-	if (set_expiry)
-		r.item.expires = expires;
-	if (!dry_run) {
-		objname(obj, 'v', r.item.version);
-		fd = openat(l.dir, obj, O_CREAT | O_EXCL | O_WRONLY | O_CLOEXEC, 0600);
-		if (fd < 0)
-			goto out;
-		created = 1;
-	}
-	rc = snapshot(parent, leaf, &r, fd, r.digest, &r.item.kind, &r.item.bytes);
-	if (rc || dry_run)
-		goto out;
-	rc = snapshot(parent, leaf, &r, -1, second, &kind, &bytes);
-	if (rc || memcmp(second, r.digest, 32) || kind != r.item.kind || bytes != r.item.bytes) {
-		if (!rc)
-			rc = 3;
-		goto out;
-	}
-	if (found && !timed_out(old.item.expires) && !memcmp(old.digest, r.digest, 32)) {
-		memcpy(r.item.version, old.item.version, 16);
-		memcpy(r.key, old.key, 32);
-	} else if (fsync(fd) || fsync(l.dir)) {
-		rc = 7;
-		goto out;
-	}
-
-	/* Refreshes preserve earlier privacy choices, including legacy records.
-	 * Local-only and explicit recipient/delegate changes withdraw defaults. */
-	if (replace_acl || replace_via)
-		r.link_default = 0;
-	else if (!found && r.item.kind == 'd')
-		r.link_default = 1;
-	if (r.item.kind != 'd')
-		r.link_default = 0;
-	if (found && r.link_default == old.link_default &&
-	    r.item.expires == old.item.expires && r.n == old.n && r.nvia == old.nvia &&
-	    !memcmp(r.via, old.via, r.nvia * 32) &&
-	    !memcmp(r.acl, old.acl, r.n * 32) && !memcmp(old.item.version, r.item.version, 16)) {
-		rc = 0;
-		goto out;
-	}
-	if (r.item.epoch == UINT64_MAX) {
-		rc = 6;
-		goto out;
-	}
-	r.item.epoch++;
-	rc = put_record(&l, &r);
-	/* On directory fsync failure a rename may already be visible. Keep the
-	 * new object in that ambiguous case rather than orphaning a live record. */
-	committed = !found || memcmp(old.item.version, r.item.version, 16);
-	if (!rc && found && committed) {
-		objname(oldobj, 'v', old.item.version);
-		if (unlinkat(l.dir, oldobj, 0) && errno != ENOENT)
-			rc = 7;
-	}
-out:
-	if (fd >= 0)
-		close(fd);
-	if (created && !committed)
-		unlinkat(l.dir, obj, 0);
-	if (parent >= 0)
-		close(parent);
-	if (root >= 0)
-		close(root);
-	leave(&l);
-	xf_wipe(&r, sizeof(r));
-	xf_wipe(&old, sizeof(old));
-	return rc;
-}
-int xv_add(const struct xv_ctx *c, const char *path, const unsigned char (*acl)[32], size_t n,
-	   int replace_acl, uint64_t expires, int set_expiry, int dry_run)
-{
-	return xv_add_via(c, path, acl, n, replace_acl, expires, set_expiry, dry_run, NULL, 0, 0);
-}
-static int erase_as(struct locked *l, const char *name, struct record *r, struct xv_summary *summary, const char *operation)
-{
-	char obj[36];
-	unsigned char absent[32] = { 0 };
-	int deleted, rc = audit_begin(l, r, operation, 'D', XV_AUDIT_REMOVED, absent);
-	if (rc)
-		return rc;
-	objname(obj, 'v', r->item.version);
-	deleted = unlinkat(l->dir, name, 0) || fsync(l->dir);
-	rc = audit_replay(l);
-	if (rc || deleted)
-		return rc ? rc : 7;
-	if (unlinkat(l->dir, obj, 0) && errno != ENOENT)
-		return 7;
-	if (summary) {
-		summary->entries++;
-		summary->bytes += r->item.bytes;
-		if (r->item.received)
-			summary->subscriptions++;
-		else
-			summary->publications++;
-	}
-	return 0;
-}
-static int erase_record(struct locked *l, const char *name, struct record *r, void *summary)
-{
-	return erase_as(l, name, r, summary, r->item.received ? "unsubscribe" : "unpublish");
-}
-int xv_del_report(const struct xv_ctx *c, const char *path, struct xv_summary *summary)
-{
-	struct locked l;
-	struct record r;
-	char name[36];
-	int rc, found = 0;
-	if (!xv_stored_path_ok(path))
-		return 2;
-	rc = enter(&l, c, 1);
-	if (rc)
-		return rc;
-	{
-		unsigned char generation[16];
-		rc = transfer_generation(&l, generation, 1);
-	}
-	if (!rc)
-		rc = lookup(&l, path, &r, &found);
-	if (!rc && found) {
-		objname(name, 'm', r.item.share);
-		rc = erase_record(&l, name, &r, summary);
-	}
-	leave(&l);
-	xf_wipe(&r, sizeof(r));
-	return rc;
-}
-int xv_del(const struct xv_ctx *c, const char *path)
-{
-	return xv_del_report(c, path, NULL);
-}
-int xv_clean_report(const struct xv_ctx *c, struct xv_summary *summary)
-{
-	struct locked l;
-	int rc = enter(&l, c, 1);
-	if (rc)
-		return rc;
-	{
-		unsigned char generation[16];
-		rc = transfer_generation(&l, generation, 1);
-	}
-	if (!rc)
-		rc = records(&l, erase_record, summary);
-	leave(&l);
-	return rc;
-}
-int xv_clean(const struct xv_ctx *c)
-{
-	return xv_clean_report(c, NULL);
-}
-static int authorize(struct locked *l, const unsigned char peer[32], const unsigned char share[16],
-		     const unsigned char version[16], uint64_t epoch, struct record *r)
-{
-	char name[36];
-	int rc;
-	if (!peer)
-		return 5;
-	objname(name, 'm', share);
-	rc = get_record(l, name, r);
-	if (rc)
-		return rc;
-	return visible(l->ctx, r, peer) && !memcmp(version, r->item.version, 16) && epoch == r->item.epoch ? 0 : 5;
-}
-int xv_allowed(const struct xv_ctx *c, const unsigned char peer[32], const unsigned char share[16],
-	       const unsigned char version[16], uint64_t epoch)
-{
-	struct locked l;
-	struct record r;
-	int rc = enter(&l, c, 0);
-	if (rc)
-		return rc;
-	rc = authorize(&l, peer, share, version, epoch, &r);
-	leave(&l);
-	xf_wipe(&r, sizeof(r));
-	return rc;
-}
-int xv_export(const struct xv_ctx *c, const unsigned char peer[32], const unsigned char share[16],
-	      const unsigned char version[16], uint64_t epoch, int *fd, unsigned char key[32])
-{
-	struct locked l;
-	struct record r;
-	char obj[36];
-	struct stat st;
-	int rc = enter(&l, c, 0);
-	if (rc)
-		return rc;
-	*fd = -1;
-	rc = authorize(&l, peer, share, version, epoch, &r);
-	if (!rc) {
-		objname(obj, 'v', version);
-		*fd = openat(l.dir, obj, FILEFLAGS);
-		if (*fd < 0 || fstat(*fd, &st) || !S_ISREG(st.st_mode)) {
-			if (*fd >= 0)
-				close(*fd);
-			*fd = -1;
-			rc = 7;
-		} else
-			memcpy(key, r.key, 32);
-	}
-	leave(&l);
-	xf_wipe(&r, sizeof(r));
-	return rc;
-}
-struct member {
-	char *path;
-	char kind;
-};
-static int member_cmp(const void *a, const void *b)
-{
-	return xfu_cmp_path(((const struct member *)a)->path, ((const struct member *)b)->path);
-}
-static int check_tree(struct member *m, size_t n)
-{
-	size_t i;
-	QSORT(m, n, member_cmp);
-	for (i = 0; i < n; i++) {
-		char parent[XV_PATH], *slash;
-		struct member key, *match;
-		if (i && !xfu_cmp_path(m[i - 1].path, m[i].path))
-			return 6;
-		if (!*m[i].path)
-			continue;
-		memcpy(parent, m[i].path, strlen(m[i].path) + 1);
-		slash = strrchr(parent, '/');
-		if (slash)
-			*slash = 0;
-		else
-			parent[0] = 0;
-		key.path = parent;
-		match = bsearch(&key, m, n, sizeof(*m), member_cmp);
-		if (!match || match->kind != 'd' || strcmp(match->path, parent))
-			return 6;
-	}
-	return 0;
-}
-/* Decrypt and verify all frames even when sealed-only. Plaintext is written
- * only to a private staging inode/directory if the caller requested apply. */
-static int extract(int fd, struct record *r, int stage, const char *name)
-{
-	struct stream s;
-	struct member *members = NULL;
-	size_t cap = 0, nm = 0, i, json_pos = 0;
-	int rc, tree = -1, current = -1;
-	unsigned char type;
-	uint64_t remaining = 0;
-	uint32_t n;
-	rc = stream_init(&s, fd, r);
-	if (rc)
-		return rc;
-	for (;;) {
-		char path[XV_PATH], leaf[256], kind;
-		uint64_t size;
-		int parent, mode;
-		rc = take_frame(&s, &type, &n);
-		if (rc)
-			break;
-		if (json_pos && type != 'M' && type != 'Z') {
-			rc = 6;
-			break;
-		}
-		if (type == 'B') {
-			unsigned char plain[32];
-			uint32_t required = remaining > XV_CHUNK ? XV_CHUNK : (uint32_t)remaining;
-			if (!required || n != required) {
-				rc = 6;
-				break;
-			}
-			xf_sha256(s.buf, n, plain);
-			xf_sha256_update(&s.json.file_hash, s.buf, n);
-			rc = json_block(&s.json, n, plain, s.cipher);
-			if (rc)
-				break;
-			if (current >= 0 && write_all(current, s.buf, n)) {
-				rc = 7;
-				break;
-			}
-			remaining -= n;
-			continue;
-		}
-		if (remaining) {
-			rc = 6;
-			break;
-		}
-		if (current >= 0) {
-			if (fsync(current)) {
-				rc = 7;
-				break;
-			}
-			close(current);
-			current = -1;
-		}
-		if (type == 'M') {
-			if (!nm || !n) {
-				rc = 6;
-				break;
-			}
-			if (!json_pos) {
-				rc = json_end(&s.json, r->item.path, r->item.kind);
-				if (rc)
-					break;
-			}
-			if (n > s.json.n - json_pos || memcmp(s.json.p + json_pos, s.buf, n)) {
-				rc = 6;
-				break;
-			}
-			json_pos += n;
-			continue;
-		}
-		if (type == 'Z') {
-			if (!json_pos || json_pos != s.json.n) {
-				rc = 6;
-				break;
-			}
-			xf_sha256_final(&s.sha, r->digest);
-			if (memcmp(s.buf, r->digest, 32) || !eof(fd) || !nm || s.bytes != r->item.bytes)
-				rc = 6;
-			else
-				rc = check_tree(members, nm);
-			if (!rc && tree >= 0 && fsync(tree))
-				rc = 7;
-			break;
-		}
-		size = n - 10;
-		memcpy(path, s.buf + 10, (size_t)size);
-		path[size] = 0;
-		kind = (char)s.buf[0];
-		mode = s.buf[1];
-		remaining = get64(s.buf + 2);
-		if ((kind != 'd' && kind != 'f') || mode > 1 || (kind == 'd' && (remaining || mode)) ||
-		    remaining > XV_MAX_FILE || s.bytes > XV_MAX_TREE - remaining || memchr(path, 0, (size_t)size) ||
-		    (nm ? (!xv_path_ok(path) || r->item.kind != 'd') : (*path || kind != r->item.kind)) ||
-		    nm >= XV_MAX_ITEMS || (s.metadata += n) > XV_MAX_MANIFEST) {
-			rc = 6;
-			break;
-		}
-		s.bytes += remaining;
-		rc = json_entry(&s.json, path, kind, mode, remaining);
-		if (rc)
-			break;
-		if (nm == cap) {
-			struct member *v;
-			cap = cap ? cap * 2 : 16;
-			v = realloc(members, cap * sizeof(*v));
-			if (!v) {
-				rc = 7;
-				break;
-			}
-			members = v;
-		}
-		members[nm].path = strdup(path);
-		if (!members[nm].path) {
-			rc = 7;
-			break;
-		}
-		members[nm++].kind = kind;
-		if (stage < 0)
-			continue;
-		if (*path)
-			parent = parent_at(tree, path, 0, leaf);
-		else {
-			parent = openat(stage, ".", DIRFLAGS);
-			memcpy(leaf, name, strlen(name) + 1);
-		}
-		if (parent < 0) {
-			rc = 6;
-			break;
-		}
-		if (kind == 'd') {
-			if (mkdirat(parent, leaf, 0700))
-				rc = errno == EEXIST ? 6 : 7;
-			if (!rc && !*path && (tree = openat(parent, leaf, DIRFLAGS)) < 0)
-				rc = 7;
-		} else {
-			current = openat(parent, leaf, O_CREAT | O_EXCL | O_WRONLY | O_CLOEXEC, mode ? 0700 : 0600);
-			if (current < 0)
-				rc = errno == EEXIST ? 6 : 7;
-		}
-		if (!rc && fsync(parent))
-			rc = 7;
-		close(parent);
-		if (rc)
-			break;
-	}
-	if (current >= 0)
-		close(current);
-	if (tree >= 0)
-		close(tree);
-	for (i = 0; i < nm; i++)
-		free(members[i].path);
-	free(members);
-	stream_clear(&s);
-	return rc;
-}
-/* Only deletes private staging data or a previously verified demoted version. */
-static int remove_tree(int parent, const char *name, unsigned depth)
-{
-	struct stat st;
-	int fd, rc = 0;
-	DIR *d;
-	struct dirent *e;
-	if (fstatat(parent, name, &st, AT_SYMLINK_NOFOLLOW))
-		return errno == ENOENT ? 0 : 7;
-	if (!S_ISDIR(st.st_mode))
-		return unlinkat(parent, name, 0) ? 7 : 0;
-	if (depth > 129 || (fd = openat(parent, name, DIRFLAGS)) < 0)
-		return 7;
-	d = fdopendir(fd);
-	if (!d) {
-		close(fd);
-		return 7;
-	}
-	for (;;) {
-		errno = 0;
-		e = readdir(d);
-		if (!e) {
-			if (errno)
-				rc = 7;
-			break;
-		}
-		if (!strcmp(e->d_name, ".") || !strcmp(e->d_name, ".."))
-			continue;
-		rc = remove_tree(fd, e->d_name, depth + 1);
-		if (rc)
-			break;
-	}
-	closedir(d);
-	return rc ? rc : (unlinkat(parent, name, AT_REMOVEDIR) ? 7 : 0);
-}
-static int move_private(int stage, const char *name, int parent, const char *leaf, int exchange)
-{
-#if defined(__linux__) && defined(SYS_renameat2)
-	return (int)syscall(SYS_renameat2, stage, name, parent, leaf, exchange ? 2U : 1U);
-#elif defined(__APPLE__)
-	return renameatx_np(stage, name, parent, leaf, exchange ? RENAME_SWAP : RENAME_EXCL);
-#else
-	(void)stage;
-	(void)name;
-	(void)parent;
-	(void)leaf;
-	(void)exchange;
-	errno = ENOTSUP;
-	return -1;
-#endif
-}
-static int copy_cipher(int in, int out, uint64_t plaintext)
-{
-	unsigned char buf[65536];
-	uint64_t used = 0;
-	/* Metadata, entry tags and the final frame. Tiny files can each contribute
-	 * one partial block; the file count is bounded independently. */
-	uint64_t max = plaintext + 2ULL * XV_MAX_MANIFEST + 2ULL * XV_MAX_ITEMS * 21 + 4 * 21 +
-		       (plaintext / XV_CHUNK + 2) * 21 + 32;
-	for (;;) {
-		ssize_t n = read(in, buf, sizeof(buf));
-		if (n < 0 && errno == EINTR)
-			continue;
-		if (n < 0)
-			return 7;
-		if (!n)
-			return 0;
-		used += (size_t)n;
-		if (used > max)
-			return 6;
-		if (write_all(out, buf, (size_t)n))
-			return 7;
-	}
-}
-static int current_matches(int parent, const char *leaf, struct record *r, const unsigned char want[32])
-{
-	unsigned char hash[32];
-	char kind;
-	uint64_t bytes;
-	int rc = snapshot(parent, leaf, r, -1, hash, &kind, &bytes);
-	return rc ? rc : (memcmp(want, hash, 32) ? 3 : 0);
-}
-static int receive_impl(const struct xv_ctx *c, const unsigned char owner[32], const struct xv_item *item,
-			const unsigned char key[32], int input_fd, int sealed, xv_guard guard, void *data, int require_existing)
-{
-	struct locked l;
-	struct record old, r, existing;
-	char tree[36] = { 0 }, pending[36], journal[36], spool[36] = { 0 }, obj[36], meta[36], leaf[256], oldobj[36];
-	int rc, found = 0, root = -1, parent = -1, fd = -1, has = 0, stage_safe = 0, spool_open = 0, swapped = 0;
-	int same = 0, linked = 0, writing_record = 0, journaled = 0, guard_held = 0, ready = 0;
-	struct stat st;
-	memset(&r, 0, sizeof(r));
-	memset(&old, 0, sizeof(old));
-	if (!item || !owner || (!require_existing && !key) || !memchr(item->path, 0, sizeof(item->path)) ||
-	    !xv_path_ok(item->path) || item->bytes > XV_MAX_TREE || !item->epoch ||
-	    (item->kind != 'f' && item->kind != 'd') || (!sealed && !guard))
-		return 2;
-	if (timed_out(item->expires))
-		return 5;
-	rc = enter(&l, c, 1);
-	if (rc)
-		return rc;
-	if (c->transfer) {
-		unsigned char generation[16];
-		rc = transfer_generation(&l, generation, 0);
-		if (!rc && memcmp(generation, c->transfer->generation, 16))
-			rc = 5;
-		if (rc)
-			goto out;
-	}
-	rc = lookup(&l, item->path, &old, &found);
-	if (rc)
-		goto out;
-	objname(meta, 'm', item->share);
-	if (require_existing && (!found || !old.item.received || old.item.epoch != item->epoch ||
-				 memcmp(old.item.version, item->version, 16) || old.item.bytes != item->bytes ||
-				 old.item.kind != item->kind || old.item.expires != item->expires ||
-				 memcmp(old.owner, owner, 32) || memcmp(old.item.share, item->share, 16) ||
-				 timed_out(old.item.expires))) {
-		rc = 5;
-		goto out;
-	}
-	if (found) {
-		if (!old.item.received || memcmp(old.owner, owner, 32) || memcmp(old.item.share, item->share, 16)) {
-			rc = 3;
-			goto out;
-		}
-		if (old.item.epoch > item->epoch) {
-			rc = 5;
-			goto out;
-		}
-		same = !memcmp(old.item.version, item->version, 16);
-		if ((old.item.epoch == item->epoch && !same) || (same && key && memcmp(key, old.key, 32))) {
-			rc = 6;
-			goto out;
-		}
-		r = old;
-	} else {
-		rc = get_record(&l, meta, &existing);
-		xf_wipe(&existing, sizeof(existing));
-		if (rc != 5) {
-			if (!rc)
-				rc = 3;
-			goto out;
-		}
-	}
-	r.item = *item;
-	r.item.received = 1;
-	memcpy(r.owner, owner, 32);
-	memcpy(r.item.owner, owner, 32);
-	if (key)
-		memcpy(r.key, key, 32);
-	objname(obj, 'v', item->version);
-	objname(pending, 'p', item->share);
-	objname(journal, 'j', item->share);
-	if (newname(spool, 't') || newname(tree, 's')) {
-		rc = 7;
-		goto out;
-	}
-	if (require_existing) {
-		fd = openat(l.dir, obj, FILEFLAGS);
-		if (fd < 0) {
-			rc = errno == ENOENT ? 5 : 7;
-			goto out;
-		}
-		if (fstat(fd, &st) || !S_ISREG(st.st_mode)) {
-			rc = 6;
-			goto out;
-		}
-		if (!sealed && old.has_applied && !memcmp(old.applied, old.digest, 32)) {
-			int wt = open(c->root, DIRFLAGS);
-			int dir = wt < 0 ? -1 : parent_at(wt, item->path, 0, leaf);
-			if (dir >= 0) {
-				ready = !fstatat(dir, leaf, &st, AT_SYMLINK_NOFOLLOW);
-				close(dir);
-			}
-			if (wt >= 0)
-				close(wt);
-		}
-	} else {
-		fd = openat(l.dir, spool, O_EXCL | O_CREAT | O_RDWR | O_CLOEXEC, 0600);
-		if (fd < 0) {
-			rc = 7;
-			goto out;
-		}
-		spool_open = 1;
-		rc = copy_cipher(input_fd, fd, item->bytes);
-		if (rc || fsync(fd) || lseek(fd, 0, SEEK_SET) < 0) {
-			if (!rc)
-				rc = 7;
-			goto out;
-		}
-	}
-	if (!sealed && !ready) {
-		if (fstatat(l.dir, tree, &st, AT_SYMLINK_NOFOLLOW) == 0 || errno != ENOENT) {
-			rc = 7;
-			goto out;
-		}
-		stage_safe = 1;
-	}
-	rc = extract(fd, &r, (sealed || ready) ? -1 : l.dir, tree);
-	if (rc)
-		goto out;
-	if (memcmp(r.digest, item->digest, 32) || (same && memcmp(r.digest, old.digest, 32))) {
-		rc = 6;
-		goto out;
-	}
-	if (timed_out(item->expires)) {
-		rc = 5;
-		goto out;
-	}
-	if (!require_existing && same) {
-		if (renameat(l.dir, spool, l.dir, obj) || fsync(l.dir)) {
-			rc = 7;
-			goto out;
-		}
-		spool_open = 0;
-	} else if (!require_existing) {
-		if (linkat(l.dir, spool, l.dir, obj, 0)) {
-			rc = errno == EEXIST ? 6 : 7;
-			goto out;
-		}
-		linked = 1;
-	}
-	if (!sealed) {
-		rc = guard(item->path, item->kind, data);
-		if (rc)
-			goto out;
-		guard_held = 1;
-		root = open(c->root, DIRFLAGS);
-		if (root < 0 || (parent = parent_at(root, item->path, 1, leaf)) < 0) {
-			rc = 3;
-			goto out;
-		}
-		has = fstatat(parent, leaf, &st, AT_SYMLINK_NOFOLLOW) == 0;
-		if (ready && !has) {
-			rc = 3;
-			goto out;
-		}
-		if (!has && errno != ENOENT) {
-			rc = 7;
-			goto out;
-		}
-		if (has) {
-			if (!found || !old.has_applied) {
-				rc = 3;
-				goto out;
-			}
-			rc = current_matches(parent, leaf, &old, old.applied);
-			if (rc)
-				goto out;
-		}
-		if (timed_out(r.item.expires)) {
-			rc = 5;
-			goto out;
-		}
-		if (!has || memcmp(old.applied, r.digest, 32)) {
-			rc = put_named(&l, &r, 'j');
-			if (rc)
-				goto out;
-			journaled = 1;
-			if (move_private(l.dir, tree, l.dir, pending, 0)) {
-				rc = 7;
-				goto out;
-			}
-			stage_safe = 0;
-			if (fsync(l.dir)) {
-				rc = 7;
-				goto out;
-			}
-			if (move_private(l.dir, pending, parent, leaf, has)) {
-				rc = errno == EEXIST ? 3 : 7;
-				goto out;
-			}
-			if (has) {
-				/* Competing replacement between validation and atomic exchange.
-				 * Preserve the demoted data until it has been checked again. */
-				stage_safe = 0;
-				rc = current_matches(l.dir, pending, &old, old.applied);
-				if (rc) {
-					(void)move_private(l.dir, pending, parent, leaf, 1);
-					goto out;
-				}
-				swapped = 1;
-			}
-			if (fsync(parent) || fsync(l.dir)) {
-				rc = 7;
-				goto out;
-			}
-		}
-		memcpy(r.applied, r.digest, 32);
-		r.has_applied = 1;
-	}
-	if (require_existing && (sealed || ready)) {
-		rc = 0;
-		goto out;
-	}
-	writing_record = 1;
-	rc = put_record(&l, &r);
-	if (!rc) {
-		if (swapped)
-			rc = remove_tree(l.dir, pending, 0);
-		if (!rc && journaled && (unlinkat(l.dir, journal, 0) || fsync(l.dir)))
-			rc = 7;
-		if (found && !same) {
-			objname(oldobj, 'v', old.item.version);
-			if (unlinkat(l.dir, oldobj, 0) && errno != ENOENT)
-				rc = 7;
-		}
-	}
-out:
-	if (guard_held && c->transfer && c->transfer->release_guard)
-		c->transfer->release_guard(data);
-	if (stage_safe && tree[0] && remove_tree(l.dir, tree, 0) && !rc)
-		rc = 7;
-	if (linked && !writing_record && !journaled)
-		unlinkat(l.dir, obj, 0);
-	if (spool_open)
-		unlinkat(l.dir, spool, 0);
-	if (fd >= 0)
-		close(fd);
-	if (parent >= 0)
-		close(parent);
-	if (root >= 0)
-		close(root);
-	leave(&l);
-	xf_wipe(&old, sizeof(old));
-	xf_wipe(&r, sizeof(r));
-	return rc;
-}
-/* A journal records the fully verified candidate with the pre-exchange
- * applied digest. Recovery only finishes metadata and staging cleanup. It
- * never writes new bytes into a worktree or overwrites a concurrent edit. */
-static int recover_one(struct locked *l, const char *journal)
-{
-	struct record r;
-	char pending[36], leaf[256];
-	struct stat st;
-	unsigned char work_hash[32], stage_hash[32];
-	int rc, root = -1, parent = -1, has_work = 0, has_stage = 0, new_work = 0;
-	char kind;
-	uint64_t bytes;
-	rc = get_record(l, journal, &r);
-	if (rc)
-		return rc;
-	objname(pending, 'p', r.item.share);
-	root = open(l->ctx->root, DIRFLAGS);
-	if (root < 0) {
-		rc = 7;
-		goto out;
-	}
-	parent = parent_at(root, r.item.path, 0, leaf);
-	if (parent < 0 && errno != ENOENT) {
-		rc = 3;
-		goto out;
-	}
-	if (parent >= 0) {
-		has_work = !fstatat(parent, leaf, &st, AT_SYMLINK_NOFOLLOW);
-		if (!has_work && errno != ENOENT) {
-			rc = 7;
-			goto out;
-		}
-	}
-	if (has_work) {
-		rc = snapshot(parent, leaf, &r, -1, work_hash, &kind, &bytes);
-		if (rc)
-			goto out;
-		new_work = !memcmp(work_hash, r.digest, 32);
-		if (!new_work && (!r.has_applied || memcmp(work_hash, r.applied, 32))) {
-			rc = 3;
-			goto out;
-		}
-	}
-	has_stage = !fstatat(l->dir, pending, &st, AT_SYMLINK_NOFOLLOW);
-	if (!has_stage && errno != ENOENT) {
-		rc = 7;
-		goto out;
-	}
-	if (has_stage) {
-		rc = snapshot(l->dir, pending, &r, -1, stage_hash, &kind, &bytes);
-		if (rc)
-			goto out;
-		if (memcmp(stage_hash, r.digest, 32) && (!r.has_applied || memcmp(stage_hash, r.applied, 32))) {
-			rc = 3;
-			goto out;
-		}
-		/* The only prior working copy might now be in staging. Preserve it. */
-		if (!has_work && r.has_applied && !memcmp(stage_hash, r.applied, 32)) {
-			rc = 3;
-			goto out;
-		}
-	}
-	if (new_work) {
-		memcpy(r.applied, r.digest, 32);
-		r.has_applied = 1;
-		rc = put_record(l, &r);
-		if (rc)
-			goto out;
-	}
-	if (has_stage) {
-		rc = remove_tree(l->dir, pending, 0);
-		if (rc)
-			goto out;
-	}
-	if (unlinkat(l->dir, journal, 0) || fsync(l->dir))
-		rc = 7;
-out:
-	if (parent >= 0)
-		close(parent);
-	if (root >= 0)
-		close(root);
-	xf_wipe(&r, sizeof(r));
-	return rc;
-}
-static int recover_pending(struct locked *l)
-{
-	DIR *d;
-	struct dirent *e;
-	int fd = openat(l->dir, ".", DIRFLAGS), rc = 0;
-	if (fd < 0)
-		return 7;
-	d = fdopendir(fd);
-	if (!d) {
-		close(fd);
-		return 7;
-	}
-	for (;;) {
-		errno = 0;
-		e = readdir(d);
-		if (!e) {
-			if (errno)
-				rc = 7;
-			break;
-		}
-		if (valid_name(e->d_name, 'j')) {
-			rc = recover_one(l, e->d_name);
-			if (rc)
-				break;
-		}
-	}
-	closedir(d);
-	return rc;
-}
-struct refs {
-	unsigned char (*v)[16];
-	size_t n, cap;
-};
-static int ref_record(struct locked *l, const char *name, struct record *r, void *arg)
-{
-	struct refs *refs = arg;
-	(void)l;
-	(void)name;
-	if (timed_out(r->item.expires))
-		return 0;
-	if (refs->n == refs->cap) {
-		void *p;
-		size_t next = refs->cap ? refs->cap * 2 : 16;
-		if (next < refs->cap || next > SIZE_MAX / 16)
-			return 7;
-		p = realloc(refs->v, next * 16);
-		if (!p)
-			return 7;
-		refs->v = p;
-		refs->cap = next;
-	}
-	memcpy(refs->v[refs->n++], r->item.version, 16);
-	return 0;
-}
-static int id_cmp(const void *a, const void *b)
-{
-	return memcmp(a, b, 16);
-}
-static int expire_blob(struct locked *l, const char *unused, struct record *r, void *arg)
-{
-	struct refs *refs = arg;
-	char obj[36];
-	struct stat st;
-	unsigned char absent[32] = { 0 };
-	int rc, removed;
-	(void)unused;
-	if (!timed_out(r->item.expires) ||
-	    (refs->n && bsearch(r->item.version, refs->v, refs->n, 16, id_cmp)))
-		return 0;
-	objname(obj, 'v', r->item.version);
-	if (fstatat(l->dir, obj, &st, AT_SYMLINK_NOFOLLOW))
-		return errno == ENOENT ? 0 : 7;
-	rc = audit_begin(l, r, "expire-gc", 'G', XV_AUDIT_REMOVED, absent);
-	if (rc)
-		return rc;
-	removed = unlinkat(l->dir, obj, 0) || fsync(l->dir);
-	rc = audit_replay(l);
-	return rc ? rc : (removed ? 7 : 0);
-}
-int xv_gc(const struct xv_ctx *c)
-{
-	struct locked l;
-	struct refs refs = { NULL, 0, 0 };
-	DIR *d = NULL;
-	struct dirent *e;
-	int fd, rc = enter(&l, c, 1);
-	if (rc)
-		return rc;
-	rc = records(&l, ref_record, &refs);
-	if (rc)
-		goto out;
-	QSORT(refs.v, refs.n, id_cmp);
-	rc = records(&l, expire_blob, &refs);
-	if (rc)
-		goto out;
-	fd = openat(l.dir, ".", DIRFLAGS);
-	if (fd < 0) {
-		rc = 7;
-		goto out;
-	}
-	d = fdopendir(fd);
-	if (!d) {
-		close(fd);
-		rc = 7;
-		goto out;
-	}
-	for (;;) {
-		const char *name;
-		errno = 0;
-		e = readdir(d);
-		if (!e) {
-			if (errno)
-				rc = 7;
-			break;
-		}
-		name = e->d_name;
-		if (valid_name(name, 'v')) {
-			unsigned i;
-			unsigned char id[16];
-			for (i = 0; i < 16; i++) {
-				unsigned char a = name[2 + i * 2], b = name[3 + i * 2];
-				id[i] = (unsigned char)(((a <= '9' ? a - '0' : a - 'a' + 10) << 4) | (b <= '9' ? b - '0' : b - 'a' + 10));
-			}
-			if (refs.n && bsearch(id, refs.v, refs.n, 16, id_cmp))
-				continue;
-		} else if (!valid_name(name, 't') && !valid_name(name, 's'))
-			continue;
-		rc = remove_tree(l.dir, name, 0);
-		if (rc)
-			break;
-	}
-	if (!rc && fsync(l.dir))
-		rc = 7;
-out:
-	if (d)
-		closedir(d);
-	free(refs.v);
-	leave(&l);
-	return rc;
-}
-int xv_permit(const struct xv_ctx *c, const unsigned char delegate[32], const unsigned char recipient[32],
-	      const unsigned char share[16], const unsigned char version[16], uint64_t epoch, uint64_t *expires)
-{
-	struct locked l;
-	struct record r;
-	int rc = enter(&l, c, 0);
-	if (rc)
-		return rc;
-	rc = authorize(&l, recipient, share, version, epoch, &r);
-	if (!rc && (!visible(c, &r, delegate) || !key_in((const unsigned char(*)[32])r.via, r.nvia, delegate)))
-		rc = 5;
-	if (!rc)
-		*expires = r.item.expires;
-	leave(&l);
-	xf_wipe(&r, sizeof(r));
-	return rc;
-}
-int xv_cached(const struct xv_ctx *c, const unsigned char owner[32], const unsigned char share[16],
-	      const unsigned char version[16], uint64_t epoch, int *fd, unsigned char key[32])
-{
-	struct locked l;
-	struct record r;
-	char name[36];
-	struct stat st;
-	int rc = enter(&l, c, 0);
-	if (rc)
-		return rc;
-	*fd = -1;
-	objname(name, 'm', share);
-	rc = get_record(&l, name, &r);
-	if (!rc && (!r.item.received || timed_out(r.item.expires) || memcmp(r.owner, owner, 32) ||
-		    memcmp(r.item.version, version, 16) || r.item.epoch != epoch))
-		rc = 5;
-	if (!rc) {
-		objname(name, 'v', version);
-		*fd = openat(l.dir, name, FILEFLAGS);
-		if (*fd < 0 || fstat(*fd, &st) || !S_ISREG(st.st_mode)) {
-			if (*fd >= 0)
-				close(*fd);
-			*fd = -1;
-			rc = 7;
-		} else if (key)
-			memcpy(key, r.key, 32);
-	}
-	leave(&l);
-	xf_wipe(&r, sizeof(r));
-	return rc;
-}
-
-int xv_receive(const struct xv_ctx *c, const unsigned char owner[32], const struct xv_item *i,
-	       const unsigned char key[32], int input_fd, int sealed, xv_guard guard, void *data)
-{
-	return receive_impl(c, owner, i, key, input_fd, sealed, guard, data, 0);
-}
-int xv_apply_cached(const struct xv_ctx *c, const struct xv_item *i, int sealed,
-		    xv_guard guard, void *data)
-{
-	if (!i)
-		return 5;
-	return receive_impl(c, i->owner, i, NULL, -1, sealed, guard, data, 1);
-}
-
-int xv_restore_mode(const struct xv_ctx *c, const struct xv_item *i, int sealed, xv_guard guard, void *data)
-{
-	return i && i->received ? xv_apply_cached(c, i, sealed, guard, data) : 5;
-}
-
-/* A complete, authenticated publisher inventory can invalidate a formerly
- * received version. Keep the user's working files and Git exclusion intact. */
-int xv_forget(const struct xv_ctx *c, const unsigned char owner[32], const unsigned char share[16],
-	      const unsigned char version[16], uint64_t epoch)
-{
-	struct locked l;
-	struct record r;
-	char name[36];
-	int rc = enter(&l, c, 1);
-	if (rc)
-		return rc;
-	objname(name, 'm', share);
-	rc = get_record(&l, name, &r);
-	if (!rc && r.item.received && !memcmp(owner, r.owner, 32) &&
-	    !memcmp(version, r.item.version, 16) && r.item.epoch == epoch)
-		rc = erase_as(&l, name, &r, NULL, "owner-withdrawal");
-	if (rc == 5)
-		rc = 0;
-	leave(&l);
-	xf_wipe(&r, sizeof(r));
-	return rc;
-}
-
-int xv_digest(const struct xv_ctx *c, const unsigned char recipient[32], const unsigned char share[16],
-	      const unsigned char version[16], uint64_t epoch, unsigned char digest[32])
-{
-	struct locked l;
-	struct record r;
-	int rc = enter(&l, c, 0);
-	if (rc)
-		return rc;
-	rc = authorize(&l, recipient, share, version, epoch, &r);
-	if (!rc)
-		memcpy(digest, r.digest, 32);
-	leave(&l);
-	xf_wipe(&r, sizeof(r));
-	return rc;
-}
-
-int xv_restore(const struct xv_ctx *c, const struct xv_item *i, xv_guard guard, void *data)
-{
-	return xv_restore_mode(c, i, 0, guard, data);
-}
diff --git a/xfile/xfvault.h b/xfile/xfvault.h
deleted file mode 100644
index ae71e7ab5713800103b757df763ecb2f885380c6..0000000000000000000000000000000000000000
--- a/xfile/xfvault.h
+++ /dev/null
@@ -1,102 +0,0 @@
-#ifndef XF_VAULT_H
-#define XF_VAULT_H
-#include <stddef.h>
-#include <stdint.h>
-#define XV_PATH 4096
-#define XV_ACL	64
-struct xv_transfer {
-	unsigned char generation[16];
-	void (*release_guard)(void *);
-};
-struct xv_item;
-struct xv_link_grant {
-	const unsigned char *peer;
-	const unsigned char *file_recipient; /* Only a Git-mode single-device pin. */
-	const struct xv_item *offers;
-	size_t count;
-};
-struct xv_ctx {
-	const char *store, *root;
-	unsigned char wrap[32];
-	struct xv_transfer *transfer;
-	const struct xv_link_grant *link; /* Session-scoped, never serialized. */
-};
-struct xv_item {
-	char path[XV_PATH];
-	unsigned char share[16], version[16], owner[32];
-	uint64_t epoch, expires, bytes;
-	char kind; /* 'f' or 'd' */
-	int received, materialized;
-	unsigned char digest[32]; /* frozen SHA-256 from the authenticated owner */
-};
-typedef int (*xv_cb)(const struct xv_item *, void *);
-typedef int (*xv_guard)(const char *path, char kind, void *);
-struct xv_event {
-	uint64_t sequence, timestamp, epoch;
-	char operation[24], path[XV_PATH];
-	unsigned char share[16], version[16];
-	unsigned recipients, delegates, changes;
-	unsigned char acl[XV_ACL][32], via[XV_ACL][32];
-};
-#define XV_AUDIT_CONTENT   1U
-#define XV_AUDIT_ACL	   2U
-#define XV_AUDIT_DELEGATES 4U
-#define XV_AUDIT_TTL	   8U
-#define XV_AUDIT_APPLIED   16U
-#define XV_AUDIT_REMOVED   32U
-typedef int (*xv_event_cb)(const struct xv_event *, void *);
-int xv_audit(const struct xv_ctx *, xv_event_cb, void *);
-int xv_stored_path_ok(const char *);
-int xv_path_ok(const char *path);
-int xv_begin_transfer(struct xv_ctx *, struct xv_transfer *);
-int xv_can_apply(const struct xv_ctx *, const char *path);
-int xv_add(const struct xv_ctx *, const char *, const unsigned char (*)[32],
-	   size_t, int replace_acl, uint64_t expires, int set_expiry, int dry_run);
-int xv_add_via(const struct xv_ctx *, const char *, const unsigned char (*)[32],
-	       size_t, int replace_acl, uint64_t expires, int set_expiry, int dry_run,
-	       const unsigned char (*via)[32], size_t nvia, int replace_via);
-/* A confirmed invitation authorizes only the offered immutable directory
- * records. Preflight and publication share the worktree vault lock. */
-#define XV_PAIR_MAX 128
-int xv_pair_grant(const struct xv_ctx *, const struct xv_item *offers, size_t count,
-		  const unsigned char pub[32]);
-int xv_permit(const struct xv_ctx *, const unsigned char delegate[32],
-	      const unsigned char recipient[32], const unsigned char share[16],
-	      const unsigned char version[16], uint64_t epoch, uint64_t *expires);
-int xv_cached(const struct xv_ctx *, const unsigned char owner[32], const unsigned char share[16],
-	      const unsigned char version[16], uint64_t epoch, int *fd, unsigned char key[32]);
-struct xv_summary {
-	uint64_t entries, bytes, publications, subscriptions;
-};
-int xv_preview(const struct xv_ctx *, const char *path, struct xv_summary *);
-int xv_clean_report(const struct xv_ctx *, struct xv_summary *);
-int xv_del_report(const struct xv_ctx *, const char *, struct xv_summary *);
-int xv_del(const struct xv_ctx *, const char *);
-int xv_clean(const struct xv_ctx *);
-int xv_gc(const struct xv_ctx *);
-/* NULL recipient lists local records, including expired publications.
- * A non-NULL recipient lists only active publications for that public key.
- * The callback executes under a shared vault lock; do not re-enter the vault. */
-int xv_list(const struct xv_ctx *, const unsigned char *recipient, xv_cb, void *);
-/* Local owned snapshots explicitly eligible for automatic project sharing. */
-int xv_list_linkable(const struct xv_ctx *, xv_cb, void *);
-/* Check a frozen Git-origin catalog under one vault lock. A withdrawn,
- * replaced, or expired record invalidates the key for the entire catalog. */
-int xv_check_publication(const struct xv_ctx *, const struct xv_item *, size_t);
-int xv_digest(const struct xv_ctx *, const unsigned char recipient[32], const unsigned char share[16],
-	      const unsigned char version[16], uint64_t epoch, unsigned char digest[32]);
-int xv_allowed(const struct xv_ctx *, const unsigned char recipient[32],
-	       const unsigned char share[16], const unsigned char version[16], uint64_t epoch);
-int xv_export(const struct xv_ctx *, const unsigned char recipient[32],
-	      const unsigned char share[16], const unsigned char version[16], uint64_t epoch,
-	      int *fd, unsigned char key[32]);
-/* Positioned, complete, authenticated-owner spool; key comes from a mutually
- * authenticated session. 'guard' installs and verifies the Git protections. */
-int xv_forget(const struct xv_ctx *, const unsigned char owner[32], const unsigned char share[16],
-	      const unsigned char version[16], uint64_t epoch);
-int xv_apply_cached(const struct xv_ctx *, const struct xv_item *, int sealed, xv_guard, void *);
-int xv_restore_mode(const struct xv_ctx *, const struct xv_item *, int sealed, xv_guard, void *);
-int xv_restore(const struct xv_ctx *, const struct xv_item *, xv_guard, void *);
-int xv_receive(const struct xv_ctx *, const unsigned char owner[32], const struct xv_item *,
-	       const unsigned char key[32], int input_fd, int sealed_only, xv_guard, void *);
-#endif
