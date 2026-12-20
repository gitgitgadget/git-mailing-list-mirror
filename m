Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797740277;
	b=Nic9PiJLp8m8OMlat8GxDI5PbXU8h75lEPhX/wJQk9+EzANajnxY6g6uYN3BcpETLqOB
	 gyQuxChGD9El/vn4C1V0mzaZQIgHeoImtIuQVgMlI7HvmxQYz+0wVfNfJ5xQLIA8kITIS
	 UQn2VvRTLPsWhUH5iM7uWKQKi97a9ersxNCoLHAHqrgEWzPu1CiRFP1dTCG492VH44Frh
	 47Wuf26FYi+0gSfQNdaFAkBdAGQPwWU0LoGesoxbI0/Z78ZPD3VzF8+mVPxZPTbbzGstT
	 RWnh1/hCNSjKxlV3sbcrCzfXZGamn63CsfgBUST2zVKYkuHgxBhUe7unwUcuf1IaPrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797740277;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=80d6a+GWTXIGDKsG9c+VgB7IcDcoUVTSTl2z3hgEjt0=;
	b=AMdWJbvWwC3Pmjo3WmHGEhOnHAtDbxX4bJ2xLpi+LcWJugi8y+eCyA9iE1HrvEahkavo
	 XOUFy+0oiDVoYKpa9b3EIE92y6PkeQvDOWuwRsGyzv5c1XfJujyPKgHzfhAoSBYTDpgeo
	 zFsxBbW82p5FlHuEiM6etrsNGGsLO3pEvpT+oJwPZv+YUVMzGkCaOd/+Bp0LSRzfOZZft
	 XkUnDt1P1X58EXijsiUEa5H1gkTW/g+6BHBh3R9OvtHETONW5uK/MBS5rz8VpLFdqPA1l
	 DMGwPYwBUXE3jMR+hXd7ocXacJ3WlrYqw6q3b0LbI8chKBYxoErrJnjbidOgzYOLmKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Cww00jnN;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA5AC606A31A
	for <git@vger.kernel.org>; Sun, 20 Dec 2026 04:17:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA5AC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Cww00jnN
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-3282db206d3so8164078eec.0
        for <git@vger.kernel.org>; Sat, 19 Dec 2026 20:17:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797740276; x=1798345076; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=80d6a+GWTXIGDKsG9c+VgB7IcDcoUVTSTl2z3hgEjt0=;
        b=Cww00jnN5xtYjHXgNQO8EEPV6f3WOZsd0+ytthscHfxV6hoQuWjsqjIAWrMpEqmnEm
         vOaJi3IIJDpPg5nuZCjTXPXcMfDjUamrrRaCYE2m571zwGAC1EDkUAipCGuzYu9fwsxs
         gMyMyaNSKZmcwvAp6GSx9uGshPTToHAybzX711/G+jZmipSqpg3cCsvqfkGwQQcMiQsA
         WTUwYhBrZN8FZ38+LgdsXYNconazF8K/a+R+vmUdUF9hWagF5kZjeMVFW3OMOjim3Khb
         weY8gXg0nHygGFdycqg88VIM+5xPqbBtSzoLqfhv7fXnTdGGaU8QN/6ALg7g8JFXg8J4
         mXhg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797740276; x=1798345076;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=80d6a+GWTXIGDKsG9c+VgB7IcDcoUVTSTl2z3hgEjt0=;
        b=PqwNgAX8jfbiCz6LitJlHGVRQeOJR/Oe3rpPvnzb9gKZfuy5DdWnPHf5DcLGpaHZeU
         cFFPAGvEcDvXKR03RpIuUK7BKcMGudC48b6+y7CivXVtJ3eZgPTwnHHzt+GfGbv70fy/
         /YRfJN9kEfKK40bYwUM2yevh+ubXW0YfBZY/nARK1elid0GkFI3Y6DL1PkzHQL7sTx20
         7VWpPNcGRfkje82KNiB1KN2BI2cE/Xwu0x3kWA/4AF+JRRZ1IoN0gOdBEr1W6iCA/XAF
         2wPt8i7Q8rzsgSZq3vrGOmrmYcrDqh6MY85Fj7g5vv3h6YZZ/KYFcriIAi/6Ni7OYNnp
         l5YA==
X-Gm-Message-State: AB4q+uH6qxsVzrQcfdBDComJbLk7AshoyRA6JXPgaIQSHrbuxOsJLOSF
	ZD5xp2SAbRKvlusQsq0qQaGAZhKfdTqklBVyF1OybvR1dAoBDZVpr5Uz
X-Gm-Gg: AZFdTZdruoh6p+ciHzENCTge0LmbH+pD8gnYN/Edc7Six0a/9nMjaduprqrIhUWtcsl
	BnQWz0LPGVf7KwT93fnkZ3ExGQ9VWPLCK4YI11Lw9DOuJIprOluOGF/IB1Bx22IG1Wq6JyujWmO
	ed0KGb6X0QRJLYXTlmGXDYWwreNfmnVSKOtsloLw6l9uIVpAQk9smNqgSwy+KVhfCIX9LVp49hn
	053s7nwBEFY/9CVibszvhD6dKwvqailWqm5mZLdxja3qx00ebPuNK62RLBCI81a5pbQUblhPesu
	ROyAlZQFB9qO9nodTleujDI0yWZzbZYraXbl5/0wo0oFKOxNB6Q3SI5nm34RYkIGzwkb7ZA8BvK
	3qpRejtY0yY4P8jnr8HQNjR7j/e/Hj7QArB0YckDhdwdBpvlh68rmpw/JCQbftZc5bsAMcuGjh6
	brVtQfwRylUAPZlnTxv2+YNXZgjSIaWBR3oAiOz3RYAoGJg64yztB0O2efXUUIgOmGvmXVVmC0e
	hMd9V1aiTqG6gN+xyOiZR2+J8qEgIdRI7eIvr1yo8x+KjkHhklys/af6wQ1EPUvCTzXWMYHhmBo
	dG1ElN78bJ0TgE/X4OaHiCvsjcDSPzdj9LYRN9HLtUWsolAZ4jA2pNfFzuQV6EO66lVEozRgEJK
	V5lFN7whMf0v/BD+13waH1Nd44LrM4IRaIIa3S+xdbBYryMe4sp0T8he1OMR8Ff5oflvDz68QkU
	GU9sdNFfhcA5F9hwDxiaNqrj2LRagx9i2T4g==
X-Received: by 2002:a05:7300:50f:b0:38a:45de:f6d6 with SMTP id 5a478bee46e88-38a9a3a4c15mr5248917eec.19.1797740275679;
        Sat, 19 Dec 2026 20:17:55 -0800 (PST)
Received: from jiangxin-bandwagon-2.localdomain (172.96.255.155.16clouds.com. [172.96.255.155])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a366873sm11569087eec.18.2026.12.19.20.17.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 20:17:55 -0800 (PST)
From: Jiang Xin <worldhello.net@gmail.com>
To: Junio C Hamano <gitster@pobox.com>,
	=?UTF-8?q?Aindri=C3=BA=20Mac=20Giolla=20Eoin?= <aindriu80@gmail.com>,
	Alexander Shopov <ash@kambanaria.org>,
	Arkadii Yakovets <ark@cho.red>,
	Bagas Sanjaya <bagasdotme@gmail.com>,
	Coline Vitto <mnccrew@hotmail.com>,
	Daniel Pereira <danielmaraboo@gmail.com>,
	Dimitriy Ryazantcev <DJm00n@mail.ru>,
	Emir SARI <bitigchi@me.com>,
	Emir SARI <emir_sari@icloud.com>,
	Igor Giamoniano <igorgphotoarte@gmail.com>,
	=?UTF-8?q?Jean-No=C3=ABl=20Avila?= <jn.avila@free.fr>,
	Jiang Xin <worldhello.net@gmail.com>,
	Jordi Mas <jmas@softcatala.org>,
	Mikel Forcada <mikel.forcada@gmail.com>,
	Peter Krefting <peter@softwolves.pp.se>,
	Ralf Thielow <ralf.thielow@gmail.com>,
	=?UTF-8?q?St=C3=A9fan=20Driaan=20Turvey?= <stefanturvey1912@gmail.com>,
	=?UTF-8?q?V=C5=A9=20Ti=E1=BA=BFn=20H=C6=B0ng?= <newcomerminecraft@gmail.com>,
	Yi-Jyun Pan <pan93412@gmail.com>,
	=?UTF-8?q?=E4=BE=9D=E4=BA=91?= <lilydjwg@gmail.com>
Cc: Git List <git@vger.kernel.org>
Subject: [GIT PULL] l10n updates for Git 2.98.0
Date: Sun, 20 Dec 2026 12:17:41 +0800
Message-ID: <20261220041749.161693-1-worldhello.net@gmail.com>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Junio,

Please pull the following l10n updates for Git 2.98.0.

This round adds a Japanese translation (ja) and updates the translations
for Bulgarian, Catalan, French, Irish, Indonesian, Brazilian Portuguese,
Swedish, Turkish, Ukrainian, Simplified Chinese, and Traditional Chinese.
It also clarifies how to limit the gettext clean filter to specific
paths, speeds up l10n CI setup, and lets maintainers rerun checks by
applying the l10n-retest label. CI now reports both passing and failing
checks in pull request comments.

The following changes since commit 2b8f67cf026274450a444a363100d33b45040298:

  Git 2.98-rc2 (2026-12-13 23:19:48 -0800)

are available in the Git repository at:

  git@github.com:git-l10n/git-po.git tags/l10n-2.98.0-v1

for you to fetch changes up to dd0d5a7e10d2bf70e47f972d2bbb5d577effbb7f:

  Merge branch 'ca-20261215_2' of github.com:Softcatala/git-po (2026-12-20 11:54:06 +0800)

----------------------------------------------------------------
l10n-2.98.0-v1
-----BEGIN PGP SIGNATURE-----

iQJPBAABCAA5FiEE37vMEzKDqYvVxs51k24VDd1FMtUFAmsnUuYbFIAAAAAABAAO
bWFudTIsMi41KzEuMTIsMCwzAAoJEJNuFQ3dRTLVnLoQAK98cHg4xwKn5j82TCoo
OUwZacKIoTZKEqCgLEOemjP3+wf3ps0Xg3oUYnJQY0O9XQ03VT7LBMxqUjVy24h4
SsP9uS6YWJMdSMoWUwoc9eVpPL/bSDXdDlJAhDX9H4MxkOVDP1cetkjKls5rppm5
41FF550Brc+dLpHwK5JlWW6roOfnETpZm3jFkiYOWGbLUQkMkLYdBqcW1NoBVxYt
7uTeqd0U5J3NdRWlWKQ+e6SocPVCK2LcwmxJSJiQ0F0LFGqMBwtVUrBQa1AKTpdE
sYBSp6F8zFj9GXDNt1NLWwUQeZQ9wKXeQ/YStVh/sLBM0cDHppwRJB2A5K0QCbA4
uo4y7OV+bgM+GAjckXB8N9KtnB+jQhi4aW6c4zvKDcqp0jsLACFs/QHk80EPXo5/
yYjsSOrrwd7qYvdM2ngsCBYb2WkbJsdaKoarAsmShKdLCOjRzZm8h9O0U+5Bd4vD
ee7S6ZetMRxMiCUDZ4qrqgUJgB/p/kYZoXHQjquidcydkX5lrnXyt2dlcnM8V54B
GEf6vzBo8WGXc+xmfyW3x7rjWaBvn/OTLFjBeOFWA6P5S/YeRSkif16+G/InH5Sb
IseHxyIjHVeFa6gN8LKsrnHpiQ5+Usa6jVM2oPhOzq+bE3gIse98dd7vFZWqJHea
eqd238Oq1L/KYfExzpDlUeWv
=SBXB
-----END PGP SIGNATURE-----

----------------------------------------------------------------
Aindriú Mac Giolla Eoin (1):
      l10n: ga.po: update for Git 2.98

Alexander Shopov (1):
      l10n: bg.po: Updated Bulgarian translation (6557t)

Arkadii Yakovets (1):
      l10n: uk: add 2.98 translation

Bagas Sanjaya (1):
      l10n: po-id for 2.98

Coline Vitto (2):
      l10n: add Japanese language support to TEAMS file
      l10n: add Japanese translation

Daniel Pereira (3):
      l10n: pt_BR: glossary and quality fixes
      l10n: pt_BR: update for new messages
      l10n: pt_BR: update translation for Git 2.98

Emir SARI (1):
      l10n: tr: Update Turkish translations

Igor Giamoniano (1):
      l10n: pt_BR: translate remaining 'shallow' terms

Jean-Noël Avila (1):
      l10n: fr: update translation for v2.98

Jiang Xin (26):
      ci: isolate l10n concurrency by pull request
      ci: report each l10n check attempt
      ci: pass l10n inputs to the shell safely
      ci: isolate l10n PR comment permissions
      ci: skip l10n checks for deleted refs
      ci: set timeouts for l10n checks and PR comments
      ci: post l10n reports with GitHub CLI
      ci: install git-po-helper from release assets
      ci: speed up gettext setup for l10n checks
      Merge branch 'jx/l10n-ci-reporting'
      Merge branch 'jx/l10n-ci-speedup'
      l10n: explain path-scoped gettext clean filters
      Merge branch 'zh_CN-2.98' of github.com:lilydjwg/git-po
      Merge branch 'master' of github.com:alshopov/git-po
      Merge branch 'l10n-ga-2.98' of github.com:aindriu80/git-po
      Merge branch 'fr_v2.98-rc0' of github.com:jnavila/git
      Merge branch 'l10n/zh-TW/2026-12-08' of github.com:l10n-tw/git-po
      Merge branch 'tr-l10n' of github.com:bitigchi/git-po
      Merge branch 'master' of github.com:nafmo/git-l10n-sv
      ci: retest PRs with the l10n-retest label
      Merge branch 'jx/l10n-workflow-dispatch'
      Merge branch 'master' of github.com:coolvitto/git-po
      Merge branch 'po-id' of github.com:bagasme/git-po
      Merge branch 'l10n-ptbr-2.98' of github.com:Daniel-Pereira-Linux/git-po
      Merge branch '2.98-uk' of github.com:arkid15r/git-ukrainian-l10n
      Merge branch 'ca-20261215_2' of github.com:Softcatala/git-po

Jordi Mas (1):
      l10n: Update Catalan translation

Peter Krefting (1):
      l10n: sv.po: Update Swedish translation

Yi-Jyun Pan (2):
      ci: report passing l10n checks in PR comments
      l10n: zh_TW: Update translation for Git 2.98

lilydjwg (2):
      l10n: zh_CN: updated translation for 2.98
      l10n: zh_CN: add a new member

 .github/workflows/l10n.yml |   353 +-
 po/README.md               |    53 +-
 po/TEAMS                   |     5 +
 po/bg.po                   |  5200 +++++----
 po/ca.po                   |  1006 +-
 po/fr.po                   |   912 +-
 po/ga.po                   |  1084 +-
 po/id.po                   |   940 +-
 po/ja.po                   | 26567 +++++++++++++++++++++++++++++++++++++++++++
 po/pt_BR.po                |  1364 ++-
 po/sv.po                   |   762 +-
 po/tr.po                   |  1954 ++--
 po/uk.po                   |  1199 +-
 po/zh_CN.po                |   869 +-
 po/zh_TW.po                |  4651 +++++---
 15 files changed, 39697 insertions(+), 7222 deletions(-)
 create mode 100644 po/ja.po

--
Jiang Xin
