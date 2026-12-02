Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.180
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796222007;
	b=dxMTVNnFUKZhj5dOzqWeFs3wMJq0FhzLgswMCmQuwkGE4g1qPwXb8+CU6WyAks4JPTh5
	 XF+sW53HjVoJwIMPvwAB3BK5C9Oj3GNoNGEslzA/AO4A2Y68+px3kCeHQPvHAPWNw9CCr
	 Px2Bcq/ge8t0IQkoFkmhXCuCMDxtmPQG97mCHRZfpexJmqnCTUQR5pDqAnJH0XzDfNs6S
	 WGi5pWeNL7p5WRaJtO646ZSjqspynCKdmqEpIQdqZ7pro0Gle2ODLXgxJ9J5G2M09H5Y/
	 xM22Y5GbcsOUrcAIlXANXaEv6mwPAXfLNW/KcxkynFlvQ3bMq0Nw86rj/u7eBSzYfVg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796222007;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Content-Type;
	bh=li/iHIOeSqyEhLDsUBlgSEtyBLEW8Fnp4dsE0rIBFVo=;
	b=2vxUdLpOya7EEF5G9S8Z6X+9zU+IIK+PKjoWZIfw9iKZ1jeh9vqHA9vA6DJu/i96sGkV
	 +bG2N2/xYlqtJXLRumBD4UTC84d9HIusC7EB+pXQl/wm2wALuI0n22Zwsxu1ZRzKEfNPf
	 1l+jHxHBOXyfQSFW8rXbgNN4nFjP62LDRMJRwfB7QZnd6XRPDeO8e9MwbIrybngg6vZ41
	 +5c1VfzMahuwC+ciIzpZ/M2Qqc0LZOOTe3yb2VVDjUNKAYe8hban+RnvCTEoubEH+xmgE
	 6nBikm+ZA2bWDZddClPP9zXCpv9AsOlXZI/pXMoUxXU8R+MwBxS2SR/ZJqnfDI6G2hg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eqd9T9ND;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.180
Received: from mail-qk1-f180.google.com (mail-qk1-f180.google.com [209.85.222.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 273F3606A325
	for <git@vger.kernel.org>; Wed,  2 Dec 2026 14:33:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 273F3606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eqd9T9ND
Received: by mail-qk1-f180.google.com with SMTP id af79cd13be357-9496577d4c4so1468801285a.1
        for <git@vger.kernel.org>; Wed, 02 Dec 2026 06:33:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796222006; cv=none;
        d=google.com; s=arc-20260327;
        b=Q8V0G0Wy6i4NJVFhYXv3AKCpdxCaAdhPmwZM0U/zjnmGmPlEv2fyAxR4Ciw/55vnEZ
         Ne0p72pr/k3gB23tLYF/luWoJXXTAzaAjIbXsAniYG3f8oKmkBWIJqO+r95FzRdN/wxU
         zI10WH/VyFmbNLWGjrqqzlBaJD+0EOumeg/1W967c5CIGBOZE1Uy3rEI1UMlAB8C2zgZ
         pMf+V97QDyW2XtqojR4n0hbDgVixw0F+m8OtZfEMoXqwm8uWrZQPY/OC9Xn+id2A1GvN
         uNhkJ1cRYWndaU3x/PSQE1+vdh2P6n1MDyfG5fjK8w+eWRqS+CLkSdNfKX0JqHNH6qen
         14EA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=li/iHIOeSqyEhLDsUBlgSEtyBLEW8Fnp4dsE0rIBFVo=;
        fh=AdLvfp5rDLFEqEXBqPWoMWgsTSDK6pd8NZNu0VEubK4=;
        b=lPXhPBMXNq1yTrctA0+1Z+padtNbkO6/+V8h5QVfxsOa6l8xpuOToVahn6RORV15Zq
         fIC4AXu8eNJjAve7j1a+sTdoDHc9Vrz7/hFCD0yD2+AOAoeqMuQFcbg+cmyZNMwZAMAG
         u2dTBnUUYq8UUlFpusHlth0GFSViBOi5vY0ccUcOLfWSlhjUZg3aYo5ZVg85QpnFFNr3
         pq7M7++rwCuU79RwqJ+BEGfptFQWTNy04U8YWrTqSqn4+OxqO6k9A/NxlDns/e1ugATm
         gSMzThgWALJhudQEigaNgOWKM+cD1Ik5qJTmlPczlL55mSbA1B+xPnfa49/o+pWABca9
         dtug==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796222006; x=1796826806; darn=vger.kernel.org;
        h=content-type:to:subject:message-id:date:from:mime-version:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=li/iHIOeSqyEhLDsUBlgSEtyBLEW8Fnp4dsE0rIBFVo=;
        b=eqd9T9NDsU4quD9XnfM78qrQfWURYVJBuYAFWZseF2E4VcLQihq6uMlRdzZJ6VAR7t
         A1/lAmSyCvyW2VgXKgMJpKhay8i+KrIzFXILzhdYIN/XWTCN+dbmgC7NAEkegUykVNQy
         SvAbMwm10hXL1BqETx39+PvJIOY28u3aeowRlk+Nwqrs9Fo/1XhaqsGHrqmsW59XSDgH
         3HJsq1LeyG3EtbSiO6N+xEST5fOIfmG1tRsRB/8DcypdF8WCmzZK5X7Gq8PNoPqsqOXR
         xiDw8kNJG0R72iBMpFrHm/PnhktX2cdVk362hoNI2VfFom6qx/NKDy5oMKjwTZFYWbbn
         AS+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796222006; x=1796826806;
        h=content-type:to:subject:message-id:date:from:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=li/iHIOeSqyEhLDsUBlgSEtyBLEW8Fnp4dsE0rIBFVo=;
        b=t8EU3WcumO4vDuV80nf7wTrlxgeFe2NgwMltkvIIJC0Uw97nZY6mHRZ2nyhfHuMrWz
         Q8UNJhIZ/fQCWfiyls4Wma4EpHiJS6QGgCVI5MiddSSJzqXJSWwBlCwhlm/lo+UCVnwO
         5GFYXeBhONqEHF3h4xMmpNpxzno204VZiebH1flRX8Xqd7OmTXkurbiXet9N+06N9jxG
         ftpA1NrtH22fFByVRzyLNN1iJQmznTgFmT3yhMelx/VrvasCOHRjQN2UfCteic9+COl9
         kJFhRxrdIydExT8E+j+pHuEWpOGDl8TF5aMfvEHN3+XkcLMl6DsWwKb9c35yAcmyKrih
         gRPg==
X-Gm-Message-State: APuU4Z8aY3ETKyUt1zY7bQ9S67Qt/o1TUw9oHp00wcfX8EWnJXIpDQYK
	/Ifnn0+61Xj+J4QL5rY+PaFM4fywQM+Zuxu6+g7KdcsIW/xxZxTB974YZqcuiI3tKmXbi7Ce5dn
	8ZNwAktxpixatJwJvqPDV8bbj+kWjWB+rwQ==
X-Gm-Gg: AZFdTZc5ygfpuceuuAvEDuwS8hFwQfsozY1SMuxhiWlwNss+7Q+F1wNtn5s6oYwHtop
	QCwxq6zVooNqRLzJPD5l9bJNy9gwCLyXi2QZcMtMY95pQGeDqCaK2KOowXfNoJJeeSHvsKYHQsb
	UOOX25o02VKkWYrRkLI1nvci5Wzq54zPZtpJGCrHzCi39OUSJh4yrRPwIzZ6lavzmFuPd3WnPP2
	J5fuAwZPEO/9ztaAYVkgx6iBCipZZdgMf9BZNBqMHdTEst9REkQ+XRCDjzYAP80e9dwlhUm0VxJ
	jG8JDD5xAh4nIruk5oOPNVkrq4RKVPn/qXgo+cDYv6XZ4G32lUFh7UTeO18cmTxzdgKgTUx7eCM
	ibp8wO3AYkgliRcSFmf8Ch0zgsgZSoAJrCYAiy0QUOle2YBIP0xWoJpqJ8puhWrslCK0=
X-Received: by 2002:a05:620a:8386:b0:93e:c12d:4ecc with SMTP id
 af79cd13be357-949b385ebc8mr7816898685a.44.1796222005968; Wed, 02 Dec 2026
 06:33:25 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Wed, 2 Dec 2026 08:33:25 -0600
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: keith.hughitt@gmail.com
Date: Wed, 2 Dec 2026 08:33:25 -0600
X-Gm-Features: Aa3M54pOgJd6mid0TyrdK6St9L850ahGP8DusJkRWeTr4ffaCmxDKoagQe0SxBs
Message-ID: <CAOJcpR-W7nD1THbqrU4LniUWGu486-rOO7UEto1K720aNRj+CQ@mail.gmail.com>
Subject: Main worktree path reported by git worktree list with --separate-git-dir
To: git@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

With separate Git metadata, git worktree list reports a path derived from
the metadata directory as the main worktree, even when core.worktree
specifies the actual checkout. Is that the intended behavior?

System information:

    Linux 7.3.6-arch1-1 x86_64
    git version 2.56.1
    cpu: x86_64
    built from commit: 03b41523c576f26ad34085378717a0c1b287470f
    sizeof-long: 8
    sizeof-size_t: 8
    shell-path: /bin/sh
    rust: enabled
    feature: fsmonitor--daemon
    gettext: enabled
    libcurl: 8.23.0
    OpenSSL: OpenSSL 4.1.0 23 Oct 2026
    zlib-ng: 2.3.3
    SHA-1: SHA1_DC
    SHA-256: SHA256_BLK
    default-ref-format: files
    default-hash: sha1

Reproduction:

Run with sh. The script creates two temporary repositories and removes
them on exit. It uses the physical temp path so the assertions also work
when TMPDIR is a symlink.

    set -eu
    fixture=$(cd "$(mktemp -d)" && pwd -P)
    trap 'rm -rf -- "$fixture"' EXIT HUP INT TERM

    fixture_git () {
        env -i PATH="$PATH" HOME="$fixture" GIT_CONFIG_GLOBAL=/dev/null \
            GIT_CONFIG_NOSYSTEM=1 git -c core.hooksPath=/dev/null "$@"
    }

    seed_fixture () {
        fixture_git init -q -b main --separate-git-dir "$2" "$1"
        test "$(fixture_git -C "$1" rev-parse --show-toplevel)" = "$1"
        test "$(fixture_git -C "$1" rev-parse --absolute-git-dir)" = "$2"
        fixture_git -C "$1" -c user.name=Fixture \
            -c user.email=fixture@example.invalid \
            commit -q --allow-empty -m fixture
        fixture_git -C "$1" worktree add -q --detach "$3"
    }

    seed_fixture "$fixture/primary" "$fixture/metadata" "$fixture/linked"
    fixture_git -C "$fixture/primary" worktree list --porcelain
    fixture_git -C "$fixture/linked" worktree list --porcelain
    fixture_git -C "$fixture/primary" config core.worktree "$fixture/primary"
    fixture_git -C "$fixture/linked" worktree list --porcelain
    fixture_git -C "$fixture/metadata" rev-parse --show-toplevel
    fixture_git -C "$fixture/linked" worktree list --porcelain -z |
        tr '\000' '\n' | sed -n '1p'

    variant="$fixture/variant"
    mkdir -p "$variant/store"
    seed_fixture "$variant/primary" "$variant/store/.git" "$variant/linked"
    fixture_git -C "$variant/linked" worktree list --porcelain
    fixture_git -C "$variant/store" rev-parse --show-toplevel
    fixture_git -C "$variant/primary" config core.worktree "$variant/primary"
    fixture_git -C "$variant/linked" worktree list --porcelain
    fixture_git -C "$variant/store" rev-parse --show-toplevel

Expected behavior:

The git-worktree manual says the main worktree is listed first. I'd
expect the first record to report the checkout path when it is known from
core.worktree, or the manual to explain how the listed path is chosen
when the Git directory is separate.

Actual behavior:

The first three listings begin with "worktree <fixture>/metadata". The
linked record correctly names "<fixture>/linked". After setting
core.worktree, rev-parse prints "<fixture>/primary" and the first
NUL-delimited record still says "worktree <fixture>/metadata".

In the variant, both listings begin with "worktree <fixture>/variant/store".
Before core.worktree is set, rev-parse run in store also prints
"<fixture>/variant/store". Afterward it prints "<fixture>/variant/primary".
This means that checking whether the listed path is itself a Git
top level can still identify the wrong directory.

Source and prior search:

get_main_worktree() takes the real path of repo_get_common_dir() and
strips any trailing /.git on both master and next. The common directory
has no back-pointer to the main checkout, so Git appears to infer the
path from the metadata location. In these fixtures core.worktree is the
explicit record of the checkout path once configured.

https://github.com/git/git/blob/master/worktree.c
https://github.com/git/git/blob/next/worktree.c
https://git-scm.com/docs/git-worktree

Searches of Git/GitGitGadget issues and pull requests, indexed Git list
discussions, and the 2.54 through 2.56.1 release notes found no matching
correction. PR 2208 concerns repo info path keys:
https://github.com/git/git/pull/2208

The search could have missed an earlier discussion. The branch comparison
is from source inspection. The reproduction above ran on Git 2.56.1.

Should git worktree list honor core.worktree for the main entry when set?
If the entry is intended to keep its current meaning, what command
should consumers use to identify the main checkout in this layout?
