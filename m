Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796090982;
	b=YlHMxChd3ABM45ktWvwkOIu0kYr4cau9V1QDOElxjrsVjbeArjJPhu6VIdZxOFPBy61w
	 VWsDh1UVuikZeku2nUIns/v8x9qPek5LYSpTigcW7fY+j4/LAubfm7yzUMLy7qljgz5jc
	 VrFjzliBCBz/1bFW5vIRKseELqHX9AvvwkDLKpaZqC7Qc0rO/bcW6y4ztDfFTO3s4lumT
	 fxA6l1RI9E6/ZUlyUokNgF7kghy+Z6bBGFdlCzzTYTF7v6GA4vx74P15gqIaSd+BRpbg7
	 C1bj6BUeM9N9Ct7fGue4RoVv+PU3+tccdBptn2ZOah2/UyZ3jwFszSgdWBf+hw61sug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796090982;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=LSpGklygym7e/rzfYY8xQPaOYEgxiHcKfzo+733pcOc=;
	b=GScpp4A6jqHdNQTk6gAH50+iAUmDc9ato4Lc3S+PMuxk7i89QETOgvTLxB5ed9B1ZqGc
	 pRESHN8Zrc4gDN3JVHkXarDuBULZ8rR6TvyTxM8GmagtjIDm/Mgn/wFxYiVJ9gA/kNfD/
	 wxjzAgK3LyGocJcknvE2t1kcUPxgQoQjnrpMFUHkA/sfYjcV0gSMHsz1kZGZ6W5l0l3iW
	 c57xEaiN1oS8wskt27nHuTQsn5VSZRilScSZF8C2WryLFBeR9bEj1JDzqznakE+rOrKUG
	 rvZsaoa0Z+S4/E7s9rjwHH0j1b9cG27ZfocV8lIth2tllP7RbVvc7EJsK41X5AF+/WQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kCMiA8+K;
	arc=none smtp.remote-ip=74.125.82.50
Received: from mail-dl1-f50.google.com (mail-dl1-f50.google.com [74.125.82.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99E5B606A31A
	for <git@vger.kernel.org>; Tue,  1 Dec 2026 02:09:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99E5B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kCMiA8+K
Received: by mail-dl1-f50.google.com with SMTP id a92af1059eb24-1b5adf7eacdso3253392c88.1
        for <git@vger.kernel.org>; Mon, 30 Nov 2026 18:09:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796090981; x=1796695781; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=LSpGklygym7e/rzfYY8xQPaOYEgxiHcKfzo+733pcOc=;
        b=kCMiA8+K02tVg7KyuZ0/8uRnQPFyaIzZ3gPiBwoZ/NvEPWLocS82UoaTbecDubJtGg
         m18mlWEyVvPAiXvy2/v91cwoBA6MWKXLSZiVj8KfYLmO5QduvQZRJAVE22eNaXzxYplx
         XcUaPgQYF5Cy9cLyRRqxDoULGE6TbVnPiQS9Kz9x7i+XfEVsW6McGqs4/GO4i9dSihuL
         gy8MgZjNdoDnD7zk8TWLA12XTV3o+PV1gP2J9UGUjQkoxhveoGDdJ15Msi+27es54hTC
         aPmdLFkz8W/7MuRsVVjjjVhJRO4IrNj92R2rdaSU93Wz5EFeikoSesL1DHZT91ao7GUW
         OEzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796090981; x=1796695781;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LSpGklygym7e/rzfYY8xQPaOYEgxiHcKfzo+733pcOc=;
        b=eHCh1Ev2Rc4BSyGo1oRncjNdr7jzRGbo9TFPrZcqEjunyq+3BmPqq04blutVVcMKS6
         JMj8TNjdAGZnJexGrJyksyy6S8H7JcMTjR9W1xjc7MxO9ZVZFhZ7ON3xExm/pP9ZBgQj
         5h+VGhhNGTgVhfaen48ecYVGhAlduS2+IF4R4W8LrKLyAK9ohZPNRweJeLMQTFN7gXsj
         /vNFIK2+N34fEEMBiA5MnAZTlliV4aEBe0smTzO8q6RXHk/5zmFq0k2i/lVUBP0//akD
         JpBSgpg1qIf+6G/0m3l+BHWtUqkgcq/EVR2g77VXJe10i84SxyikWtBiu8XkjfW1jhxy
         7E0w==
X-Gm-Message-State: APuU4Z+1h6FBoesdjoVyrW7u8C6DQSQcvW26/y9VrdjW4pEAr5M8HGsa
	ryr9oXPExyQ0sm+9Z6CBJ9dmWi41EFlbD3kAml7H8lKMU+MB/cTqpm+ESThOhErl
X-Gm-Gg: AZFdTZfQKUrSAeAr7wUtjlNHPZRLOoyVR7rsfk+A/3UZwdCaxT1v/o9lpYPrdFOPYLY
	3iKps1n9xDKHz7gJHyXwRXjXR1LcjUnOfsCDAWLmxK7f1IbudX0fn84eNxHsjiX0pASM59Egg6s
	K3gnKzg4SH+oMDdxwO9BFRjYwSwT8MnQ/1gHYY8b4OSsdXEwdZyV/wXxw3sU51o8km5gjVOl1TZ
	beluiVVQdrYJ9kQxKmhzCXqFYtV99ocidcCzZxaKpyOaKC+06EN5wzj/iIConW9cFTYotVyajIS
	vwbyWX2mLG6lY5rY4Q7DImkYunlpYQ78kCmvjiX7Os/MkcChN6aHgH9IR+/8VbNqFJqhipInrgt
	OChyz1CTtfvvWueqqO5KgY8Q+CH2xCfDNmKMeBhNGKYBRf1cXaIgbMM5pvuKKkW8bhGi/bKFoqU
	n7ZSLorqb48fbrtFFeHYWOVlNC7ayZ4+mPEL38pEFJDTQ6/n3sGHrphNV7QslgGzwyahLgkhHt7
	C6c9Qyqd+fkUi8dib9vehrNUWI+qPVY9hMwZnLPzxilJ2sdVSswzAnjEi5U/BA404QO/revUXlb
	Ovh0M6+yqKluLWrwoQWLyUh/5/TXP+rKrg92U5PoW2+/sO3R7emZr5AuQEJKKeND9vE7Q5SMrVV
	w1CtTEn8jyFh1M6tI0ck//H9tBI14oO7FP6ca5OVuNlGtkqBRggrbw5n1PKViie54FqxyIpFMd7
	9WD3ZZ3reFm5p3
X-Received: by 2002:a05:7022:1587:b0:168:3243:c911 with SMTP id a92af1059eb24-1b556903a3bmr41974739c88.37.1796090980566;
        Mon, 30 Nov 2026 18:09:40 -0800 (PST)
Received: from jiangxin-bandwagon-2.localdomain (172.96.255.155.16clouds.com. [172.96.255.155])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b59d8c0cafsm27340433c88.7.2026.11.30.18.09.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 18:09:39 -0800 (PST)
From: Jiang Xin <worldhello.net@gmail.com>
To: Git List <git@vger.kernel.org>,
	=?UTF-8?q?St=C3=A9fan=20Driaan=20Turvey?= <stefanturvey1912@gmail.com>,
	Alexander Shopov <ash@kambanaria.org>,
	Mikel Forcada <mikel.forcada@gmail.com>,
	Ralf Thielow <ralf.thielow@gmail.com>,
	=?UTF-8?q?Jean-No=C3=ABl=20Avila?= <jn.avila@free.fr>,
	=?UTF-8?q?Aindri=C3=BA=20Mac=20Giolla=20Eoin?= <aindriu80@gmail.com>,
	Bagas Sanjaya <bagasdotme@gmail.com>,
	Daniel Pereira <danielmaraboo@gmail.com>,
	Dimitriy Ryazantcev <DJm00n@mail.ru>,
	Peter Krefting <peter@softwolves.pp.se>,
	Emir SARI <bitigchi@me.com>,
	Arkadii Yakovets <ark@cho.red>,
	=?UTF-8?q?V=C5=A9=20Ti=E1=BA=BFn=20H=C6=B0ng?= <newcomerminecraft@gmail.com>,
	=?UTF-8?q?=E4=BE=9D=E4=BA=91?= <lilydjwg@gmail.com>,
	Yi-Jyun Pan <pan93412@gmail.com>
Cc: Jiang Xin <worldhello.net@gmail.com>
Subject: [L10N] Kickoff for Git 2.98.0 translations
Date: Tue,  1 Dec 2026 10:09:32 +0800
Message-ID: <20261201020936.111304-1-worldhello.net@gmail.com>
X-Mailer: git-send-email 2.51.0.rc2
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

Hi,

Git v2.98.0-rc0 is out, and the translation window for Git 2.98.0 is
open. Since the last release, 116 catalog entries have been added or
changed and need translation updates.

Please open a pull request in git-l10n/git-po by Sat, 19 Dec 2026:

    https://github.com/git-l10n/git-po/

The workflow below is adapted from `po/README.md`.


## The `po/git.pot` file is generated and not kept in the repository

The l10n coordinator no longer generates `po/git.pot` before each round, and
that file is not committed to the repository.

You can build it locally with:

    make po/git.pot

This step is optional: when you refresh your `po/XX.po` file (see below),
`po/git.pot` is generated automatically as part of the process.


## Refresh `po/XX.po` before you translate

Before updating `po/XX.po`, pull the latest commits from the `master` branch
of `git-l10n/git-po`, for example:

    git pull --rebase git@github.com:git-l10n/git-po.git master

Then refresh `po/XX.po` against the current sources with:

    make po-update PO_FILE=po/XX.po


## AI-assisted translation

Using AI coding tools together with `po/AGENTS.md`, l10n contributors can
translate a freshly generated `po/XX.po` with a prompt such as:

    Translate po/XX.po with reference to po/AGENTS.md

Please treat any AI-generated output as a draft. It should be reviewed and
approved by someone who understands both the technical context and the target
language. The best outcomes combine AI-assisted speed with human judgment,
cultural nuance, and community review.


## Set up filter drivers for `po/XX.po` before you commit

Comments in `po/XX.po` may include source location lines like:

    #: add-interactive.c:334

Those locations help translators find context in the source, but they add
noise and consume a lot of repository space, so we strip them from `po/XX.po`
before commits.

Content filters are configured for `po/XX.po` files so that the clean filter
removes location comments (`#: ...` lines) from what Git commits. Inspect
the active filter with:

    git check-attr filter po/XX.po

Configure whichever filter driver matches your setup for `po/XX.po`, or
configure both:

    git config --global filter.gettext-no-location.clean \
               "msgcat --no-location -"

    git config --global filter.gettext-no-line-number.clean \
               "msgcat --add-location=file -"

After you commit your `po/XX.po` changes, open a pull request against the
l10n coordinator repository:

    https://github.com/git-l10n/git-po/


## Address feedback from the l10n CI on your pull request

The helper at https://github.com/git-l10n/git-po-helper helps the Git l10n
coordinator and contributors check Git l10n contribution conventions. It also
runs in GitHub Actions as the l10n CI pipeline that validates each pull request
to the `git-l10n/git-po` repository. Please address any issues it reports.


**Reminder: the update window closes on Sat, 19 Dec 2026.**

Thanks for keeping Git's translations up to date!

--
Jiang Xin
