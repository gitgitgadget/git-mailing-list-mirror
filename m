Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.240.8.30
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440439;
	b=tL3SwGrARze6jwBPx9YAq5TioU6ToBXgSi5iuuaa7H8dkpeQhpA5OHm0FoKxdDga4TaN
	 WkAh7GrINHFVTyIX4swP77u9d8lfGOX8Q2F9YIJ52WoulmTcZaeRcxOGq2PrxatCvfFva
	 v2o9X80x7Q1NCAVQU0I9mWBCLmucHvGUFwvPO5iLJY9AnrIDZ80g5/nltWFlvcGt+Ytqr
	 /29tPac1m8MU6jZ8Xl6gVgMzXqqmumW5RZteaLiaVibVzeAlgNjW5qxTRj4IqP6FKcKy/
	 m3oq0oDHOv4az+wpswVr2o8pEZRRxWwYkDUMZlVFXQahUk5iX4qHtc1ilXaACCUfIIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440439;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:From:To:Subject:Date:
	 Message-ID:Content-Type:Content-Transfer-Encoding:MIME-Version:
	 Feedback-ID:X-SES-Outgoing;
	bh=qrQtTWgW3t+S1PkifcdI5zGcmp0suOgVy0rT+AkFwG4=;
	b=HRe0xMshkOcsYqG9mJfi2TuLRu79nfjG1ZDe9NqyHSkPVG7+cidUP7uan28gTov46LgB
	 2ai18ic5AASbhmar11Zq3FqCvxwhyqRZfdfflHjgImMUTzdZwaWc6WyDt7155+LD1ldNO
	 2ZAOfbbNn8LZ3u2d1zQoC1tjCiVm0jXUcf36qtAppijm11SXEHqc2IJGHzDUE2AouefR/
	 6liJvzr8lwQ4KSOXfXK/ZC0CJaokI9hVa7ZmIFksMpWc2h09O8kHoiHfG2n1VMyqyooHG
	 7WlzowvtZQS53vWlOUg4JogFMiT8pDSDStM96B1zztFkFxLvKtt2NEs+aYzoM2mIHUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=synthetic-insights.ai;
	spf=pass smtp.mailfrom=amazonses.com;
	dkim=pass header.d=synthetic-insights.ai header.i=@synthetic-insights.ai header.a=rsa-sha256 header.s=3kaf64mqehxlww5fsncpkb74qwhmqguv header.b=YvwnZPEa;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=aenb2WLh;
	arc=none smtp.remote-ip=54.240.8.30
Received: from a8-30.smtp-out.amazonses.com (a8-30.smtp-out.amazonses.com [54.240.8.30])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4144606A320
	for <git@vger.kernel.org>; Wed, 16 Dec 2026 17:00:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4144606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=synthetic-insights.ai
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazonses.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=synthetic-insights.ai header.i=@synthetic-insights.ai header.a=rsa-sha256 header.s=3kaf64mqehxlww5fsncpkb74qwhmqguv header.b=YvwnZPEa;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=aenb2WLh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=3kaf64mqehxlww5fsncpkb74qwhmqguv; d=synthetic-insights.ai;
	t=1797440437;
	h=From:To:Subject:Date:Message-ID:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=STrvLugWu5/60PMSiX2qUYQJ+W5VK4PES6dN5PHLGcY=;
	b=YvwnZPEajLOOWwY9nwoosn3bXAlh/JXaplzs+zb5zY14fK7u18ZE9RCWTKifPgo2
	OYH7E6/itmAHxinT1VFdFYI+Gpp9KShm2A4I97fQlB+qbsX60qsJP7cvn+6g3P/Kt7x
	M42pNVbbT2J1FR2HU9bZleyK/J/K2s+grj9d2GHcvTj1w8eiwgyPRMD8yWAf7XQU55S
	wL/XQqbX+5U+EyDkpgDhM8XTXSp1tcvYqyePgQCMmGYj8XDoWOznfJFpk5UEh8L/8vZ
	AA2rEot7AjIQmmX14xsdj7NZ3I5e6anKhurH8BfuVBKydJjjDRshUxLRhkuPXEIZ7cK
	DdP8ZBoY4A==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=224i4yxa5dv7c2xz3womw6peuasteono; d=amazonses.com; t=1797440437;
	h=From:To:Subject:Date:Message-ID:Content-Type:Content-Transfer-Encoding:MIME-Version:Feedback-ID;
	bh=STrvLugWu5/60PMSiX2qUYQJ+W5VK4PES6dN5PHLGcY=;
	b=aenb2WLhSyVlcO+2i/W6VAI79+dHimdZo+qk8sAGUWmOyBz+VydEalg69px3NGMT
	5NSofR9qOOV1GXEIaamV2N5Z5O4CKoMlZNoUF8MZ9akTu7Ebn1PVEBfbiq4S5T+ijkE
	S4dFtmlGSVBR7zTdGiZqmGsb8VXbBs6ZaMIqE574=
From: "Brian R. Miller" <brian@synthetic-insights.ai>
To: git@vger.kernel.org
Subject: [BUG] gc deletes reachable objects from a partial clone that also
 fetches from a non-promisor remote
Date: Wed, 16 Dec 2026 17:00:37 +0000
Message-ID: <010001a27fcc7ced-7c4b7b51-efc2-4d0d-8dab-b7ffccef3048-000000@email.amazonses.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Feedback-ID: ::1.us-east-1.e9g4Lq0INaoaosqD3SPJ+9pXP4tW3YnEwVNo6br8QdA=:AmazonSES
X-SES-Outgoing: 2026.12.16-54.240.8.30

git version 2.54.0 (also read against the v2.54.0 source)

In a partial clone, `git gc` (repack -a -d --cruft with the default gc.pruneE=
xpire, then prune) deletes objects
that are still reachable from refs. We hit it twice in one day on two machine=
s. One lost two reachable commits,
and gc then failed with "unable to parse commit". The other would have lost 5=
,171 reachable blobs, as measured
on a copy.

Why it happens. repack keeps (1) the objects stored in .promisor packs and (2=
) what `pack-objects --all
--reflog --indexed-objects --exclude-promisor-objects` reaches. That walk mar=
ks every promisor object
UNINTERESTING, so it stops at them. A non-promisor object that is reachable o=
nly through a promisor commit or
tree is in neither set: it goes to the cruft pack and expires. index-pack --p=
romisor is meant to prevent this
(record_outgoing_links / repack_local_links). It does not, in two cases.

1. No fault needed (reproducer below).
   - maybe_record_name_entry() records only subtree links, never a tree's blo=
b entries. The comment there says
     the blob case has "not been observed yet".
   - repack_local_links() skips a link whenever the first copy odb_read_objec=
t_info_extended() finds is in a
     promisor pack.
   - A lazy fetch uses noop negotiation, so its pack carries promisor copies =
of every commit and tree in the
     closure of what was asked for, including ones the repository already hol=
ds from a non-promisor remote.
     That pack is the newest, so every link resolves to it and is skipped.
   - The older plain copies are then shadowed: gc's walk stops at the promiso=
r copies, and the blobs under them,
     which no promisor pack holds, expire.
   - In our case a plain pack of 41,420 objects lost 5,170 reachable blobs th=
is way after a burst of ordinary
     lazy fetches.

2. The fetch dies after index-pack's final() has renamed the pack into place =
with its .promisor file, but before
   repack_local_links() has finished.
   - Two ways this happens: index-pack's stdout reader is gone when final() r=
eports (SIGPIPE), or the process
     group is killed by a timeout. A stale "fetch-pack <pid> on <host>" .keep=
 file is the trace it leaves.
   - The local objects that the new promisor objects link to stay non-promiso=
r.
   - A later ordinary fetch finds everything local and only moves refs.
   - The next gc then drops the non-promisor ancestors of any promisor commit=
 it walks, ref tips included.
   - We reproduced this with real SIGKILLs during repack_local_links (3/3 run=
s lose the commit; 2/2 controls keep
     it).

Reproducer for case 1 (about 3 s; file:// remotes in a temp dir):

    #!/bin/bash
    set -e; W=3D$(mktemp -d); cd "$W"; export HOME=3D$W GIT_CONFIG_NOSYSTEM=
=3D1
    git config --global init.defaultBranch main; git config --global protocol=
.file.allow always
    git config --global maintenance.auto false; git config --global gc.auto 0
    git config --global user.name t; git config --global user.email t@t
    git init -q up; (cd up; echo 1 > f1; git add -A; git commit -qm base)
    git clone -q --bare up origin.git
    git -C origin.git config uploadpack.allowFilter true
    git -C origin.git config uploadpack.allowAnySHA1InWant true
    git clone -q --filter=3Dtree:0 "file://$W/origin.git" clone
    git -C clone config fetch.unpackLimit 1
    (cd up; git checkout -q -b b; mkdir dc; echo b2 > dc/b2; echo c > fc; git=
 add -A; git commit -qm C
     git push -q ../origin.git b)
    git clone -q --bare up hub.git                              # a plain (no=
n-promisor) mirror
    (cd up; echo d > fc; git add -A; git commit -qm D; git push -q ../origin.=
git b)
    D=3D$(git -C up rev-parse b); B2=3D$(git -C up rev-parse b~1:dc/b2)
    git -C clone remote add hub "file://$W/hub.git"; git -C clone fetch -q hu=
b   # C, trees, blobs: plain pack
    find clone/.git/objects/pack -type f -exec touch -t "$(date -v-1d +%Y%m%d=
%H%M)" {} +   # the plain pack is older
    git -C clone cat-file -t "$D" >/dev/null                    # an ordinary=
 lazy fetch
    find clone/.git/objects -type f -exec touch -t "$(date -v-21d +%Y%m%d%H%M=
)" {} +       # older than 2 weeks
    git -C clone cat-file -e "$B2" && echo "before gc: dc/b2 present, reachab=
le from hub/b"
    git -C clone gc -q
    GIT_NO_LAZY_FETCH=3D1 git -C clone cat-file -e "$B2" 2>/dev/null && echo =
kept || echo "LOST reachable blob dc/b2"

(On GNU date use `date -d '1 day ago'` / `date -d '21 days ago'`.) With gc.pr=
uneExpire=3Dnever nothing is lost.
Without the lazy fetch nothing is lost. Without the 1-day touch, the outcome =
depends on whether the two packs'
mtimes tie.

Possible fixes, for discussion:
- repack_local_links(): treat a link as protected only if no non-promisor cop=
y exists, rather than judging by the
  first copy found. Record blob entries too, at least when the blob is presen=
t locally.
- index-pack: run repack_local_links() before final() installs the .promisor =
file (or install both together), so
  a fetch that dies cannot leave the incoming pack promisor and its local lin=
ks unprotected.
- Or in repack: have the reachable pass continue through present promisor obj=
ects to collect the non-promisor
  objects below them, rather than stopping there.

Our workaround: gc.pruneExpire=3Dnever, plus a check that repacks any reachab=
le non-promisor object gc would drop
into a new .promisor pack. We can share the check.
