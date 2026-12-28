Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798424388;
	b=EjMq7gRYx0rNe3zC2RIE49G7qJqlsav5eFPSEuRlphJGnN2r2q4qu/+6X8KIScNwLD5O
	 oIYtu2B4rEdNn9u6+nNZAj8Ht8ZusTmgQdn/k3FaTCO+vMHsPVlwpoO9Q+T61L/xtriAQ
	 tNJIaQNIy0Sv4lA+yHbgZOhd2X5MzBC4Qy1qKk2AtTDtZRRtA5bI6RuhIfXv/pgLQOcwz
	 s+aGK+UGpNeDVm0B9eK0HF7LqmjuW9Z2B9U9dXdQgSW4IZVLno12HrTTc7obh+R7pxamC
	 pF5sbs9t1sndaiL+0ka90QdXnKF+z3s6yJtyKYKQeEZ3fP7nykckXVmYnVRh3/AZ1+A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798424388;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Content-Type:
	 Content-Transfer-Encoding;
	bh=hI602CrzGl8Wk+QWkVvFLh0pTjlnkg2soLDpFthJpsQ=;
	b=ZlH9L0Ps29WiYBZn9jGsgCBMfALWb3MThEkWVdVsPV9gvKnvi4Im299/rA5I+KXX+e8u
	 F518lL70fbHsqrFVBu2b1YnN3VqWE98FS3Hj7Zdvccd/Pk7HEprz6YzBOORN0DVYcnxdH
	 HJ2QO8dzsVQcVSfIwBS560+HWvJX2uXSiNTXqD5ZNBF8ts/yMRs00IHmRqPgIA6woXoU+
	 4EuTX2kmDrN+s94L4SkgX2I6ZaXTtQRlUm2+8C45VCGebmqYX7WsYRrIZmA8pmqMUyvJw
	 ESJUSFD/m1rmvwJ2XBSGH2qn57/Vj0q4cPleDA+/oZrncHMMblY7TV1TLyNY39hTg4Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=toshimaru.net;
	spf=pass smtp.mailfrom=toshimaru.net;
	dkim=pass header.d=toshimaru-net.20260707.gappssmtp.com header.i=@toshimaru-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=EAKTaRUc;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.178
Received: from mail-pg1-f178.google.com (mail-pg1-f178.google.com [209.85.215.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75578606A31F
	for <git@vger.kernel.org>; Mon, 28 Dec 2026 02:19:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75578606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=toshimaru.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=toshimaru.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=toshimaru-net.20260707.gappssmtp.com header.i=@toshimaru-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=EAKTaRUc
Received: by mail-pg1-f178.google.com with SMTP id 41be03b00d2f7-cd6028ff33fso2536508a12.0
        for <git@vger.kernel.org>; Sun, 27 Dec 2026 18:19:48 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798424388; cv=none;
        d=google.com; s=arc-20260327;
        b=omggt17Yuwm5qo0W1JdJfivDg1j4mpLmxr9kQ0GZ2K4himHxYzUhPWpEopQCwgM01Q
         GVDoJcKoPo5QW7Lh0NKO4xCW8lo2ktM74aFEvEYwloMy04s1Rvy80xsbxDWdDmIvAkpD
         Zxapymd5DISuILbRWQ13Qz5C7Wfa1iDaeUCsJTEqZUvxSXgXKxbMYFuljn/kkYjTcfdk
         FDZ8tO2RKCIvqmIxt8ytxJd7vIF40HrugnfwPII3twEK8ONmY8qVUcVB8iDRtMcnwIqw
         hl/bgmVy3iR9UAPY6s9hCTXMiFNBLDZXvkHLzTMDjAKtPQp0Slc39TV/jlFDidvBlObf
         Qqig==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:to:subject:message-id:date:from
         :mime-version:dkim-signature;
        bh=hI602CrzGl8Wk+QWkVvFLh0pTjlnkg2soLDpFthJpsQ=;
        fh=AdLvfp5rDLFEqEXBqPWoMWgsTSDK6pd8NZNu0VEubK4=;
        b=fiGvSr1/CZHgxbOtqdFsnCEZaXJ5FHLslC/XJ8sdDrlDI2XjJIlbEXGO2KnYrQkhhl
         Ux6Wx/YgI/WdPlELESyKpcugrhEEiViJ5swhAfBnS0ht22vSSlQg122srUQM47e4Kt13
         RuD0WAdgfS8ZdAI7SUjodK6nH9BrohEf2d8gCdT1OylmmdDqt3Mn+Gfw2dBZy9kMiEGp
         9T6vOOPxd/2h23cgwhnv3oVxJr+7OWL/saQlxTqxqVpBg7ZmgUYYFXnLZmoOIQ32eM1l
         p4oyy8T0YoeYbXcH72lx69K1T36ENe4+qaC4aDQt5klD81lJg8kLhPB+uzwXNN1I2ssX
         p4pA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=toshimaru-net.20260707.gappssmtp.com; s=20260707; t=1798424388; x=1799029188; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:to:subject:message-id:date
         :from:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hI602CrzGl8Wk+QWkVvFLh0pTjlnkg2soLDpFthJpsQ=;
        b=EAKTaRUctfoDF+JqWls1w+l0b5eNfTcdL7l/SlHpCr77fifRrH7kC+Dv81ZkQEwX0V
         OSb5Qx779rmeQ5F9JR3EoeRrV4mhX+st9J+5Z/qB6TiwnNGTTWMDKM/d/k9mJLKeuigN
         QwMp6ftHZx/o3RnMGl0EHVKNX1Mpb7HV7Od6cHuLJ3LN2giziGUtSYatW6pUOl6/Py8g
         F7f6kktdByOJF0Hk+VXXIZepZRYFCpAyafRBC9xwgSwRANHv9+AHN+qs3zA36bVeHyFr
         SimxrIma84b0FrHb1GFsMyrKqnJ5VajnBYU/U3AnFkKOZDCux2Xu53V69379OfIZ/njn
         gCng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798424388; x=1799029188;
        h=content-transfer-encoding:content-type:to:subject:message-id:date
         :from:mime-version:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=hI602CrzGl8Wk+QWkVvFLh0pTjlnkg2soLDpFthJpsQ=;
        b=irDrLEZJQhjJxrswhlSxLrCpmAMNir3583XOWJ1PlcQpNGOLzf8biCS8rt4YlZmgeh
         qsREwPbfg1l5hcZ9sqE3WC9wYf1C/Hg1FdzVXDHRsNTMoRiJsNdeTulQ/lR4OpOTCF4x
         MTLxcbQahyeqYnxhMQmf2fXvaP17EoR9orXHqIizfveOh2yr7a5bq5ta2TvBhAZ9Lvdq
         Qn/mz4dIEhs66YU+s2hJ78rrJ9R0RXoVycYhnt9aKWOuTM5NljIfqVfPptfhyxIqvdNB
         D9NU77iAqxWvmE5MuRwdswYLcoRBYhtwPH5/OyGjp5LDisTvmAnpfdOIAu90C/PY11lq
         EqFg==
X-Gm-Message-State: AB4q+uF6UUNH8+an5nWwnC/PXsrUMfLJ+G9ELDwO0Qca9JhebgT7E77h
	3+gheR4giEZms4vP0SHhHGhal0PGbkEEq3SN0RfB1PhemCnVSKQCc6orrepuejHUkGMtr9VZwSs
	oEKOleooNNwq6ShLjh1qw+LsdyMB/tdAh6Ph+NSjbX7SFA1H/xI0QLP7m2A==
X-Gm-Gg: AZFdTZfibnP6/sH18L/dYze1sfQO4hyc7Y5L2eRXAvHmZbSRfXLmeMfHeQlekhueZoQ
	x9sKY6OYW6OSvULcSD81ftBr640sUR2NdRbB2wiTOBflPQsr4jWuznk/pNBsEpOA+qnl+jgEWn9
	3wN5EL5GUUlWuPQI08PJfIgwBOodx995XJXhd9+KNUEeCLINp4w/sn1hhNIeOgxVoUJiW7uqm2b
	0o32X8yARlLcdd7RSrcsKkArhzdn7BS/3F6rdH5iLy8a3b+CuKYsdPDg9OFO4Bg+JnFbpndnHP4
	dMEVaJhO/hLC9w+BNQSQbRcPUBRygWqZKSmLUZoNt91AI+FyOyVaxB79Y0RZGIko5P/NuUfHTNH
	zVM5OFpAcESXiuNHIGHCKdlh0PG/2eHZDQdaHmTODdDj+b8ELY5eZnjFhLjY=
X-Received: by 2002:a05:6300:2758:10b0:436:ccfa:b912 with SMTP id
 adf61e73a8af0-436ccfabaacmr4445732637.39.1798424387613; Sun, 27 Dec 2026
 18:19:47 -0800 (PST)
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Toshi <me@toshimaru.net>
Date: Mon, 28 Dec 2026 11:19:10 +0900
X-Gm-Features: Aa3M54qrKtKqmb9ljtqMX8tUcUmOcyXM0HJEDdnqjOnLvpvlfE51QOe8eVkeNwc
Message-ID: <CABFfzquL6SYqCMBwYntE4J8W1VfpEYWMo4CH+wOhCS00A=U-bg@mail.gmail.com>
Subject: [RFC] Add a config option to control CLI display language
To: git@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi,

I'm a Japanese developer.

With Japanese CLI translations landing in Git 2.98.0,
users running a localized OS environment (such as LANG=3Dja_JP.UTF-8) who p=
refer
Git's output in English=E2=80=94or another specific language=E2=80=94curren=
tly have no way to
configure this in ~/.gitconfig.

Today, the main workarounds are:
  - Setting a shell alias (e.g. `alias git=3D'LC_MESSAGES=3DC git'`), which
    does not cover IDEs, editors, or GUI tools invoking `git` directly.
  - Exporting LC_MESSAGES=3DC globally, which affects all other CLI tools.
  - Maintaining a wrapper script earlier in PATH.

I would like to propose adding a configuration option (for example,
`i18n.language` or `i18n.locale`) to control Git's gettext message
language, and would appreciate feedback on whether this direction makes
sense before writing a full patch series.

Proposed behavior and design questions
--------------------------------------

1. Precedence with environment variables
   Many scripts and tools explicitly invoke Git with `LC_ALL=3DC` or
   `LC_MESSAGES=3DC` to get stable output. To avoid breaking scripts,
   explicit message-locale environment variables should still win:

     LC_ALL > LC_MESSAGES / LANGUAGE > gitconfig > LANG

   If a user sets `LANG=3Dja_JP.UTF-8` at the OS level and sets
   `i18n.language =3D C` (or `en`) in ~/.gitconfig, interactive Git uses
   English while `LC_ALL=3DC git ...` and `LC_MESSAGES=3Dja_JP.UTF-8 git ..=
.`
   continue to behave as expected.

2. Initialization order and startup overhead
   Currently, `git_setup_gettext()` runs early in `common-main.c` before
   configuration is read. Early errors (such as malformed config files)
   would still use the initial environment locale. Once config is read
   (for example via early config), Git could update the message locale
   if the option is set and not overridden by LC_ALL/LC_MESSAGES.

   I would welcome pointers on the cleanest place to hook this in
   without adding measurable startup overhead when the option is unset.

3. Config naming and accepted values
   - Key name: `i18n.language`, `i18n.locale`, or `i18n.messages`?
   - Values: POSIX locale identifiers (e.g. `C`, `en_US.UTF-8`,
     `ja_JP.UTF-8`), gettext `LANGUAGE`-style values (`en`, `ja`), or
     pass-through to `setlocale(LC_MESSAGES, ...)` / `LANGUAGE`?

4. Scope and child processes
   - Should this setting apply from all standard config scopes (system,
     global, local), or only system/global?
   - Should child processes inherit the setting via environment
     variables, or should only Git subprocesses pick it up from config
     so external hooks/editors keep the user's normal locale?

I am happy to work on the implementation, tests, and documentation if
there is interest in this feature. Any feedback on the idea, edge cases,
or prior discussions I may have missed would be greatly appreciated.

Thanks,
Toshi
