Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.117
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797002292;
	b=ghIeG+qArwZfXPx5jclK+Zk+KNeycxGO3YU/p3IZ0StFhU/X32QKSCmZBHE+CQpUXKcD
	 3BIWJd99O5epJsEiOr9d5QxU71h4K76okC2naXGg08If0N4xwZKG07g6qCaGI2EdgEgYF
	 ZkkpwbwIAZA1vLntozVJYneoUhSlJnWKdRw2fopA6PYgO/k+oqy2cBOvj73q9U5pNSD6t
	 v35yjKK3FMxSGXnwLnbj5KHO4+Cz/XotonLUSrPii5UCKgVBTAHNgM01twXySHNq9gyRn
	 1DcZW8raL0avvzqTgwVZsvDhXjItkpbEEgdEILyt5qn6VxRCXj/wWVXV+8GBk7gGz7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797002292;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=lk+IHWhsbI2Y0rRZJYXFZaUdcBVUDq277PhodqC5eec=;
	b=HKx1RP/exmzLEOsr495N3b/RR9ZNFA0StYrNZNz3XXhmLtgpUNC8tx5EOaXYepx5eluX
	 kArwCwFwpMtm3z9HuLLKdSIrIqOTVQhzZ9tj/6C2OqVh4g9jvfF8ro3MB24tCLdoadqCn
	 f5ZQrxmnFyc8TJfx+aZbBEldDWKY9yOKNWXnLrexMncxZR8P2K4tpDi2wapb7t+HUmcss
	 EQ8ydm8eYkDzx8HbfvMXqFW2K5E9pG7ucVt1gWkZl8qJPt4AzN9PQoyv0UT2wgoqKlz/6
	 7CRihmLVOVcSzmfctuZwkXoK8ni+UU7LQOI84lMzBWKRQgZ6gwyu/vjgy/l20elX8oA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=raidlab.org;
	spf=pass smtp.mailfrom=raidlab.org;
	dkim=pass header.d=raidlab.org header.i=@raidlab.org header.a=rsa-sha256 header.s=protonmail header.b=Z8z7LcQh;
	arc=none smtp.remote-ip=79.135.106.117
Received: from mail-106117.protonmail.ch (mail-106117.protonmail.ch [79.135.106.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57A63606A31A
	for <git@vger.kernel.org>; Fri, 11 Dec 2026 15:18:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57A63606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=raidlab.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=raidlab.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=raidlab.org header.i=@raidlab.org header.a=rsa-sha256 header.s=protonmail header.b=Z8z7LcQh
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=raidlab.org;
	s=protonmail; t=1797002278; x=1797261478;
	bh=lk+IHWhsbI2Y0rRZJYXFZaUdcBVUDq277PhodqC5eec=;
	h=Date:To:From:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=Z8z7LcQhnbyYGvtB3+CRcxxWPXspy457QaCj4DKFFv7SY5iWXTWmpriuYvp292jYQ
	 WhyOe4r2mRbrfe7kzIIHuQAbjqYL5ezpKyQfBTTzFOS3gZ58wa2IVz3oAnJgyhZ/CR
	 9rbcVbz8jg80UTTAy9iUYE1m+dAK4ulFAa0r6iFrpJGUJiqF/hReF5GNaxXjs72K2n
	 mCq93cKEZQ/UjlV1kvOO8vQRmYpkJKBtYTJHimk4zIYhcqqSktFOQ85zK8siH9ymrW
	 PX+jtfF4P5AMXbuNIQPG7A2V0AmDUqa6TY2NYVUtuH6w5pwGMgFtj2MGqe2Eli22Ll
	 iWckclPe0L7oA==
Date: Fri, 11 Dec 2026 15:17:54 +0000
To: "git@vger.kernel.org" <git@vger.kernel.org>
From: Miroslav Cimerman <mc@raidlab.org>
Subject: [BUG] format-patch --base: prerequisite-patch-id ignores the indent heuristic
Message-ID: <IVlzAk5SuEypODHDfH7eK52spVx1tgs7eoFRDYKOY9dF9PfzrKKb1b5aSjkbZZ3IIN0MGUeCn8sBQtZ7ELkFx9fqalVNtlvb_j-BBn1iwt4=@raidlab.org>
Feedback-ID: 232820807:user:proton
X-Pm-Message-ID: bcc46bdcb5b95fc0f062a81d541879e9ecbc0307
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Hi,

git format-patch --base writes prerequisite-patch-id values that do not
match "git patch-id --stable" of the prerequisite patches as
format-patch prints them. This happens whenever the indent heuristic
moves a hunk. Tools that look up the prerequisites by patch ID, like
"b4 shazam", then do not find these patches.

I hit this with a kernel patch [1] on top of an unmerged series of
mine. For two patches of the series, a lore search with "patchid:"
finds the mail by its own patch ID, but nothing by the ID in my
trailer. The Sashiko review bot then reported "Failed To Apply" for
my patch, probably for this reason.

Reproducer (2.53.0 and master effcdde351 give the same IDs):

  git init -q t && cd t
  printf '1\n2\n/* function */\nfoo() {\n    foo\n}\n\n3\n4\n' >f.c
  git add f.c && git commit -qm base && git tag base
  printf '1\n2\n/* function */\nbar() {\n    foo\n}\n\n/* function */\nfoo(=
) {\n    foo\n}\n\n3\n4\n' >f.c
  git commit -qam prereq && git tag prereq
  printf '1\n2\n/* function */\nbar() {\n    foo\n}\n\n/* function */\nfoo(=
) {\n    foo\n}\n\n3\n5\n' >f.c
  git commit -qam top

  git format-patch --stdout --base=3Dbase -1 HEAD | grep prerequisite-patch=
-id
  git format-patch --stdout -1 prereq | git patch-id --stable | cut -d' ' -=
f1
  git format-patch --stdout --no-indent-heuristic -1 prereq | git patch-id =
--stable | cut -d' ' -f1

Output:

  prerequisite-patch-id: ee8d2e19b911ba792946e16dda907009ce74d39e
  f140a1d227eb40aa9b8601f946b9564b19f7bf03
  ee8d2e19b911ba792946e16dda907009ce74d39e

The trailer matches the patch without the indent heuristic, not the
patch that format-patch prints.

diff_get_patch_id() in diff.c sets xpp.flags to 0. So the ID comes from
a Myers diff without the indent heuristic. The printed patch has the
indent heuristic, which is the default since 2.14 (33de716387). The ID
also ignores diff.algorithm and --diff-algorithm.

git-format-patch(1) says that "git patch-id --stable" gives the
prerequisite-patch-id of a patch. The message of 0570be79ea (patch-id:
fix stable patch id for binary / header-only, 2022-10-24) says the same
about the patch IDs that format-patch computes. So this looks like a
bug.

A 2022 thread [2] reports "different patch-ids" for "equally valid
diffs", probably for the same reason. A reply there [3] says that git
cannot promise to keep the same diff algorithm and parameters. Here,
however, the same git with the same options gives two different IDs for
one commit.

I have a patch with tests. It makes prepare_bases() pass the diff
algorithm and the indent heuristic of format-patch to the ID. Renames
and -U<n> still give a different ID. The patch does not change that.
git cherry, --cherry-pick and rebase keep their current patch IDs.

Is this the direction you want, or should the IDs stay as they are?

[1] https://lore.kernel.org/linux-btrfs/20261121205657.1108500-1-mc@raidlab=
.org/
[2] https://lore.kernel.org/git/69440797f302729d59f19c0994916e193c9dbf58.16=
65737804.git.gitgitgadget@gmail.com/
[3] https://lore.kernel.org/git/xmqqtu3zss47.fsf@gitster.g/

Miroslav
