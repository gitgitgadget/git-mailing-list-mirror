Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797366766;
	b=zSppcUf7WCQ15KSPU8O1q7Cy35TAxbj2K0jRUFdoc3JGXFFQ1KmqMNXtzfR5yefgX3BY
	 xD6SNMLJBnqwd7V79mQ8wYmVuIigchJ0FXtnYrCmg+6OsLZKRu/3dzrapdsznb4YHCRq7
	 +NqSWqGZTedPky36nuW9DnyX2PHrgOK6xR8X6MO7kQm3zWVY+CgjZxyKq+sJEdhEBisH6
	 Fh9PToyQwyeYvsFk2dE+yqmMxxlLOcAuxiZyAUXzf7fJB5N6Tv1OCEF/Yp0ckwaerlPog
	 ub/y7c00k8ovPvfbYnuer1ekybpJnW+QSIctQgAe4flHOErbd/8GUHywBcrJZ+30FEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797366766;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type;
	bh=QYAaG8F6oadg/gj1QM4AqW/t7CC7n+OzGgpaVKiC+Dg=;
	b=ggOFSQIhymlEU1lS4WOKTQSia3NnyYjbSlK1Iy1hQ16Wa4mPZcVA3hn16VgudHCU4mVL
	 3rDBzSOM7qwx3Mt9RaLwUkbw99+E0K0lgvI5d+hOUfTwEVaaT/LoseQZPed1CrOAfj/Jx
	 gRXl6HE+YPcSay11YwKmFyZhtqBjcTO3jbcatrh83buFykIrfD8nHvXK+FQGgWMqiNXDv
	 xYsEhWVonU7ymMiYC/N/UeG/qii9Rcl+Wbwpx44gqt7rH+/h4EipVFbdlVgcXJh6q0Iq/
	 ggi+psjvdidDCYrMYPoUAggRUvGPpcl3MPHmjyqMsz8W9A7Rn5yeSCq+BxYpFuM1BNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=protonmail.com;
	spf=pass smtp.mailfrom=protonmail.com;
	dkim=pass header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=jmOtJg14;
	arc=none smtp.remote-ip=79.135.106.101
Received: from mail-106101.protonmail.ch (mail-106101.protonmail.ch [79.135.106.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D152606A331
	for <git@vger.kernel.org>; Tue, 15 Dec 2026 20:32:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D152606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=protonmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=protonmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=jmOtJg14
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1797366763; x=1797625963;
	bh=QYAaG8F6oadg/gj1QM4AqW/t7CC7n+OzGgpaVKiC+Dg=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=jmOtJg14tPq6JbDgvLbvxixLvp12mM5DJCFsuBwWpzn3BmYT6wogG7g08EuHTxmCH
	 V0QH55IjrqWw64dLBkqvu4yXkLe4+KYXywkiWqr5kEUjWPvipHCVGs7DV2nRcZxLVb
	 aoMC4A1pRdT/asjnKYaBM6kz89lbkTzfvMwgF6sBXmQFQXg2zkZDK1iYdijlM7VXqo
	 06qlIrosR9SgC0adyRkts1qSmmvZLir/9TjIV8psUVGp62GpwA3UIwRYHGZ8sa/4wI
	 KgeZJ012xg8dOdLK58v76VDDN9hwSWlSxCCzSU5c+ylGA5nM5OnYLeba9r3l5XUcxB
	 l1SoBvHcoz1jw==
Date: Tue, 15 Dec 2026 20:32:39 +0000
To: Ben Knoble <ben.knoble@gmail.com>
From: ATTILIO ALESSIO <attilio.alessio@protonmail.com>
Cc: Alessio Attilio via GitGitGadget <gitgitgadget@gmail.com>, git@vger.kernel.org, gister@pobox.com
Subject: Re: [PATCH v2 0/4] rm: stage .gitmodules removal on --cached
Message-ID: <XK0_MOOdnHnkpYaCo_K3kaFEPaFHnfhto5uRgLs8S6ozB_DixYuCH5DlFC5TUFeK4lSsSq-uEfmXScWjYFaGPsN0JT-4UXBbY2Mcxuwevy4=@protonmail.com>
In-Reply-To: <39006BEF-025E-4777-8074-65700372A441@gmail.com>
References: <pull.2365.v2.git.1797355022.gitgitgadget@gmail.com> <39006BEF-025E-4777-8074-65700372A441@gmail.com>
Feedback-ID: 158305026:user:proton
X-Pm-Message-ID: 62c350b9016fa613981cab35f80210e5636d0b74
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; protocol="application/pgp-signature"; micalg=pgp-sha512; boundary="------e562524d9aa1fef0cd097b495037bc08eb4cf64a086c5a3d909465c439d9df2a"; charset=utf-8

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--------e562524d9aa1fef0cd097b495037bc08eb4cf64a086c5a3d909465c439d9df2a
Content-Type: multipart/mixed;boundary=---------------------01e7a8e31f7022b154be56731398db47

-----------------------01e7a8e31f7022b154be56731398db47
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain;charset=utf-8

Hi Ben,

Sorry about that, I forgot to include the summary of changes in the cover
letter.

Changes since v1:
- Replaced the temporary file approach in `remove_path_from_gitmodules_in_=
index()`
  with pure in-memory config manipulation by introducing
  `git_config_remove_section_in_mem()`.
- Dropped the `get_gitmodules_section_for_path()` helper that relied on
  `submodule_from_path()` (which reads from the working tree or fails in b=
are
  repositories), parsing the staged `.gitmodules` blob directly via
  `git_config_from_mem()` instead.
- Added strict checks (`die()`) if the staged `.gitmodules` entry cannot b=
e read
  or is not a blob, rather than silently ignoring it.
- Expanded commit messages and documentation (`git-rm(1)`) for clarity.
- Added new test cases in `t3600-rm.sh` covering bare repositories (no wor=
king
  tree), `--dry-run`, preservation of comments/other submodule sections, a=
nd
  non-blob staged `.gitmodules` entries.

Best,
Alessio
-----------------------01e7a8e31f7022b154be56731398db47--

--------e562524d9aa1fef0cd097b495037bc08eb4cf64a086c5a3d909465c439d9df2a
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----

wrsEARYKAG0Fgmsho9kJEChTxUkNXp/XRRQAAAAAABwAIHNhbHRAbm90YXRp
b25zLm9wZW5wZ3Bqcy5vcmfOP81vVt2fChYzjq1pMl2lGUu7lJkj0024czah
SPa9eRYhBFac0FsKMyEPbw2vTShTxUkNXp/XAAD2QwEA8JVBDr8Y396ltrvH
f6KQj+bmWqHvmeiWQe6k8zXM9PgBAJtm4z7DSOKqox3KKF/1MG4X0enZDkTi
RSWIwLUHvRkA
=iGVA
-----END PGP SIGNATURE-----


--------e562524d9aa1fef0cd097b495037bc08eb4cf64a086c5a3d909465c439d9df2a--

