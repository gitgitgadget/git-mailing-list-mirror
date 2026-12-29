Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798514193;
	b=Qq2H9e6g5Qqfer7HaSgAU63gBa7wlt+U1/av/k4mbOOo9nAsyTnHmf6yOzJ1ZgahpAw9
	 lSCCqLWfhpzsgMo80wpO7diefZmfyd94exUTTSQ3U0u4M12f76+MMOSIWXo+eHnAnvKXZ
	 /gcNvyezviTgFc/Y8Cfd/FN98MprMQbXYeHoU0ieHqfHBWLqPqFlF18r80qusvYWPQJUP
	 BLTMV9JoMyj4IOW2ArHxVUjm2vvVKML8BuvcqK8wMtT4wXCW+LRrYA+G3ribyphEP6I2H
	 LOqVGbnxQo9a1wI+HvcX4XPDBAshdU7eXdGK/rHTtjnX9txYErYrKTRdVFY1mbLlpvg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798514193;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Content-Type;
	bh=a1rKZkLwVe18mcTzcEA3dmUe7ObNf/6oeQ+MfQKyoII=;
	b=fzAKylEOmsz7vtrgy5g2/DldQzpkTp8NQvNso05KUSGKhEBDNSK2JBTRa9PgOG4j53K4
	 tr2z/pPsfW3vNiVRcc/HlH8Tx4w+PUG7K4KWHT9/T72wtSLLdVYYE/Ctgc0YEFwsrK14w
	 yzzO6ObkPgVtuyCfybQGa5gay1Xlob70I5zzrrnbNXqrz4Dxy5YmkwcGUZ9jnbuZvFdQB
	 L0b2Gs5KNFvOpxB8+eValLH7GMUGqWTDuNcxwCLg/8tuSwH0hToTbAXvo5DttX6Br9cur
	 28yS2Q5HxMLFFnsMD85xzkci/fl8b3LZe55hUymEYUUCCjzZKhagKY7g77ucXgrhEXA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Dx8FyEIr;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67429606A31F
	for <git@vger.kernel.org>; Tue, 29 Dec 2026 03:16:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67429606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Dx8FyEIr
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4efb90d8790so3703949f8f.0
        for <git@vger.kernel.org>; Mon, 28 Dec 2026 19:16:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798514192; cv=none;
        d=google.com; s=arc-20260327;
        b=Izmb+g96eJ4G9HVq0sNTIrpNvGNp4xWP8+H0FlYbKGpCDQ1ScxAuxdCwS0ssCkPyG5
         SmPhIjKc+ZWJuGFi55SG4S60IivZwHWDzX75q87ABgxqSzZRJB4i/hkHjearCKgyLw93
         sTsMJgG2XVU/UgeL4vJOzYrMCQt8kZqttsboFpqnTo8lbBca47Qz0o7ngu0e1PRyP3zJ
         aBE/+YtboudGcRr63FGv8KQBciOb0cGNsPAbowXjeMxZMJ2sAadWd+KDpUBYeS9dzsn0
         TRzvHlyReIB8Hg9wEDCjuFBFrzkKDD1oAldPEAnc0BH6IVdnP/YVHWx15LhmXsHPL8qz
         V5Pw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=a1rKZkLwVe18mcTzcEA3dmUe7ObNf/6oeQ+MfQKyoII=;
        fh=AdLvfp5rDLFEqEXBqPWoMWgsTSDK6pd8NZNu0VEubK4=;
        b=U64IJWNOm92RnqhEGn8PecrkTiPpSBTSJ4MXWZ+PQgdsb8nGA/y03YRvSp1KuaWdib
         OLmQ1x+sB/tPwJ09yfX4VU4Hx5uqOtxf1UfYgz8RXhGzo/HqLQOtdbu9SbBFt78V7yfH
         RjI8hdpjU7RJKnS+jcWBFt5wVI2GkCQkNQTCfZoyISEvrUa7wDcQ5onwPRVRXpQdouEk
         eloLH8rq8E7Cv6M+QFNeqSAT1zQacQcr+2GRTatPhx7hDCn69S5Y4YzOVdTXjEFIlbDI
         AtMdXtJhox2oMHMqt0bZn4Z0sChOAPBACzaWa7uhc/78EJyT9upUQLriYCOfnYcj0JvG
         R0iw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798514192; x=1799118992; darn=vger.kernel.org;
        h=content-type:to:subject:message-id:date:from:mime-version:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=a1rKZkLwVe18mcTzcEA3dmUe7ObNf/6oeQ+MfQKyoII=;
        b=Dx8FyEIrBfKHjTAx1GwfyvNbpbaoCj9jrHb+5dVIsWwBFhQEwDE6ABCDqh3G+zc2So
         i/dMzEXDCZJuLBluuRnkw2o+fVnCQ4SJI+eFO4rry6OEgfK5mBo3iMUEPuYNr90IxXav
         tiMw1huZs0VLkLMfPIGUZG5nPwLej6xBe5I9/3JUd2TpW1MHTY4LsmN/9uH7v9vT9YQF
         NureQ+nu49uhr1kRqZRInDRZ6RsJtUXcWX6ytn/tBNKLiRwtyjRfnk993W0JQ9O+AhDF
         FbzqXy4dMDVvSDAlgojhzakrcWLZHnh4ypzKZGbjo61beZCkUXCwICtVlk+O0RpzpFQl
         9tWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798514192; x=1799118992;
        h=content-type:to:subject:message-id:date:from:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=a1rKZkLwVe18mcTzcEA3dmUe7ObNf/6oeQ+MfQKyoII=;
        b=FG7cgtY8tSZ/JiCLmqaygoIIxmIgJdmKVl4NCfsCGm73LQnNwAOpMGxVqRMpEspVEx
         UofGL0XHXUN2DoTObdHIExflPnjXK6dntsjh7kAH5xArvuiowcBEuU4SpD/8/rD0s4Cv
         ZoTS0ZasLQhJrG0bVWMkQYSK0oVJsGSbwnpBYwKYUQqP4rw8ZRqHSq8JI7tjJOFRximv
         tSJrZjAJJLAi3P+vc7NWfR9mAPjM0+989WfvZxI1M+m97AQfRE6nz9HYc/3eH1HdA2og
         1q2pslHsa0Ucg7nOLrntBA1ADJAgO4FyPRg8akPL3M05fuTwNFcyKtIexT6Q17WTyUDj
         FxOA==
X-Gm-Message-State: AB4q+uGcN1T1vyH/zLI4Nkn+ZA5/0xhgc9XTNJScPltrWr1INg4pquXb
	r31dMcIjJNN7MvTN4VegIdQ5+jt6zkYq3evpk321ggDBj9YoloyLO/IFJI9Sp4ByQK+qtmHdKZD
	UZnjyw2nIuxl//lu8DpEbSZou4I0tVAc/5nlM
X-Gm-Gg: AZFdTZe40jXwzgUDe5iGHqR9aJUD38xkecz5N3THie83bSYGwjOBPJTmo5no0FB22pJ
	TK841NlAYGuZPcHH+9WKaTU0YsosJnnf4xWohQ65zMfHz92NfhS4C2gIpV5VOPxK4pM0YX09zgn
	8oNBxEPR5JkZ7P3wPzc799WkTkeG3/JHhTYt3xtELEeZn2992Nor+TsXOxwQUeBUY6LleOg8BbK
	EKLdQjGpNTbf7r6zGb9BtR7xklbTvPzW09T5iLKFTG9AMW4RVK8yd9QA+gL3U8vlMLAri/f2s7d
	/077DHFpiTGlXP69vJCV8m3r2LeKsFFmLDYBZRs97GkceTcfF7pYDtvPmHBy9F7JYV6d3Mko4Mk
	8GizJ3GEbEXkWT1g/teYJpIojaesQpb6zKlWvVMniQxox+PCbkXZ62tJioQ==
X-Received: by 2002:a05:6000:2510:b0:4f1:6e31:7f08 with SMTP id
 ffacd0b85a97d-4f16e3180b9mr5325746f8f.5.1798514191710; Mon, 28 Dec 2026
 19:16:31 -0800 (PST)
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Seth Phillips <sethphillips97@gmail.com>
Date: Mon, 28 Dec 2026 22:16:20 -0500
X-Gm-Features: Aa3M54qvHVaroTZTF95KqYP_MVTjlKuNS2ZGQFijYdCuSQeDeyJC84BJGjm8suE
Message-ID: <CABbF-9Py3QhVqZLZ53V7BKo7pvvFULATNdVLHpd4gRnq115w5Q@mail.gmail.com>
Subject: [BUG] clone: failure deletes files added by another process
To: git@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi,

When a clone fails before checkout, Git can remove files that another
process created in the destination while the clone was waiting for
the remote. I reproduced this with a single untracked file and, in a
second test, with a new local commit.

I tested Git for Windows 2.55.0.windows.3, x86_64, Windows build 26300,
using the bundled sh. Each test uses a fresh temporary directory and
a local repository. No network access or credentials are needed.

Minimal reproduction

The upload-pack stand-in runs while clone is waiting for a response.
It writes a file in the destination, verifies it, leaves a marker
outside the destination, then fails without sending any refs. This
makes the ordering deterministic without sleeps or a second terminal.

#!/bin/sh
set -eu
unset GIT_DIR GIT_WORK_TREE GIT_INDEX_FILE GIT_COMMON_DIR
export GIT_CONFIG_NOSYSTEM=1 GIT_CONFIG_GLOBAL=/dev/null
d=$(mktemp -d)
cd "$d"
echo "Scratch directory: $d"
git init -q --bare src.git

cat >fail.sh <<'EOF'
set -eu
echo notes >dst/notes
test -s dst/notes
touch verified
exit 1
EOF

status=0
git clone --no-local --upload-pack='sh ./fail.sh' src.git dst || status=$?
test -f verified || { echo 'Test setup failed' >&2; exit 2; }
echo "Clone exit status: $status"
if test -f dst/notes; then echo present; else echo missing; fi

Actual result

The marker check succeeds. Git reports that it could not read from
the remote, exits with status 128 and removes dst, including dst/notes.
The script prints "missing". Only clone itself writes to dst/.git.

Expected result

I would expect clone to report the transport failure and preserve
dst/notes. If Git cannot safely distinguish what it created, could it
leave the directory in place and warn that cleanup was skipped?

Variant with a local commit

For a closer match to the incident, replace the three lines from
"echo notes" through "touch verified" in fail.sh with these lines.
Keep the final "exit 1".

cd dst
cat .git/HEAD >&2
git symbolic-ref HEAD refs/heads/main
echo work >tracked
git add tracked
git -c user.name=Test -c user.email=test@example.org commit -qm work
echo notes >notes
git rev-parse --verify HEAD >&2
test -f tracked && test -f notes || exit 2
touch ../verified

The initial contents of .git/HEAD are 'ref: refs/heads/.invalid'.
After the commit, rev-parse prints the new commit ID. The clone then
exits with status 128 and removes dst/.git, dst/tracked and
dst/notes. The script again prints "missing".

Background

In the original incident, an HTTPS clone appeared to be waiting for
authentication. A coding agent treated the partial repository as an
abandoned clone, changed HEAD to a local branch and continued working
there. The directory disappeared during shutdown. I could not identify
the deleting process in that incident. The tests above reproduce the
loss on transport failure independently of shutdown.

I see that t/t5600-clone-fail-cleanup.sh tests removal of a directory
created by a failed clone. In builtin/clone.c, remove_junk() recursively
removes the Git directory and work tree. Would it make sense to check
for unexpected work tree contents before removing either directory,
at least when the failure happens before checkout?

Thanks!
