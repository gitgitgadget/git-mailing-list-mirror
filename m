Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.175
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798189478;
	b=g2aEAB89ULG/2as1w3Hr5UoH1z+wwvkna4HYlXYZtqhVSbHS+9txd0Z/NHi8bmbgGuJM
	 Dz/0dpbfhRE/ByUM5xq1ZVhQ/GQL8ZvQ1XSflqt5Rf1Buv9m8/yy07k2mis9MI0jGvC7k
	 +yPv+M+UF181+reH6a5HwDfE9hRajLmMRfVU7unz/PQD9v1gZ6pMol/oa0TDFibXuA4on
	 KELTNy8R2FCDLF5JGz15YI1cIuUairpkjDelACLUD2622+NJz9c5tO2C+jPznFoCLpP6Z
	 y4k9+QJg4EIvua35VEF1GuoMSShm6VQY0DYzt75ZY7HaDgP9YpU3CJ4pZs9Lr/fIN7w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798189478;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Content-Type;
	bh=BJaLTzOgR3YE0WazEnHcVVdFMiXQKbWeSceu0/y9DJo=;
	b=xWwoYvSNO4DcA8iMz8GJaTtDbHD/Dcrxx59GolxrAGFaPkKeD9VJ5ZHKx6KWAi2w6d7H
	 CFxbgZpxVzSdEmjescHFK6tB3/DwXjTS99QHU3V3CpAhMQs5vh5x9o0oU4+ixFBX16jdO
	 9KuLNzNbABFVi9oLf8neWD1u6xAB4vjWbcS37qK3CgLaBe/zw3cZM9C5Knrqv/VuAUHlP
	 pqVrjePe9qDl1acRglVz3YVT4aZNNANzCgp4vLeI7oVOekasYzDvUFeLH7fz2/N4ZCbbf
	 C7hT7V7P8EpUtJQ/pPWuzsyivrtXqfjUYJDCWvZg9ZgCv+BFHoYYqVpytUl5LOb9iYQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xJEruEDO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.175
Received: from mail-lj1-f175.google.com (mail-lj1-f175.google.com [209.85.208.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5605606A31F
	for <git@vger.kernel.org>; Fri, 25 Dec 2026 09:04:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5605606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xJEruEDO
Received: by mail-lj1-f175.google.com with SMTP id 38308e7fff4ca-3c50f9a4c51so7377611fa.0
        for <git@vger.kernel.org>; Fri, 25 Dec 2026 01:04:37 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798189476; cv=none;
        d=google.com; s=arc-20260327;
        b=COLZ3meAny4ze8JzsPeqhV/OTM3WPw0ViQ+vY1Gzbt+VU2PzcPKbo07pGJ4zAyBFPW
         8X55dH0tOIAp7J3KEXhjvKg1BVSnefryVKQWJoxYDqNANz7xPSLr4OvA+PViRxSMHVQq
         XF7wE+Gfs7dB2F5CByUV4EYtgGqh4AKDf/R7mnUaBiKnFtVUDzl0y+hUnwh3aqLTdQEo
         vm7cFokcXGo45e6X7IgIMF1fRyarl3J63hiFgAfiyIExEKayqk6FUudlgR5Hb0+kaydP
         ehmhXmTJHUCSU5UG1pq8cWgSzfLFS/QwgrNLcKIdaI6oKoU07cdDbzmooozYqiq2yf4F
         /ZDw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=BJaLTzOgR3YE0WazEnHcVVdFMiXQKbWeSceu0/y9DJo=;
        fh=AdLvfp5rDLFEqEXBqPWoMWgsTSDK6pd8NZNu0VEubK4=;
        b=WTviTaJhp3yP2HwLkcBL+QeWNt99paKdTuHXTHdgjAjhL0gmnnYCZ2d18eTtn6DNgI
         ZDq64lRJ9DBtYO2216bTKKYpKr+1lTZdM+3vt9QY8AtoiDyyPC2I4zuHz9RDYd/oVWY/
         +6I9Wv5FycPmN8/w6TyNLPFxAkPcwykuuMmcxxjhdxJ3cd5ilcDKZGiWgEZ44vXxhcnM
         uMK6mK4fOVNKF4M4PecztCyV4ykwdNl4sID3Da9kYV5h2iS6nfp0fJxw+vtWnoMj8rAe
         LGZaHJ6zd1NcIGnnSmocsNnbjcRRfuLx9NQRem30u5bKWDtsayK16AdvLnw+LIOUt2vO
         VEUg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798189476; x=1798794276; darn=vger.kernel.org;
        h=content-type:to:subject:message-id:date:from:mime-version:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=BJaLTzOgR3YE0WazEnHcVVdFMiXQKbWeSceu0/y9DJo=;
        b=xJEruEDO0saOsMDsQQdyIhQuldGtqLohERzxW/ak8c3/b+Dxt+2vzDXHpjrgXrH+rZ
         scV3MlwGAvRHkbuaZRaWhNQKQXd/r8dcDyNNu1f7bXDiOav3aWQdgvzEx1MsSD7pn0df
         LcMZJWbprbWOQcpY+J+qY7G7bY7l4GZOwuXaCnOJGgPi5rg10hC89N8joPdXOsPx1BiV
         9xh6x+colX2/MZ2LQREfebZDoO8G4Gf4MC2VDrYh8Ysj8scyFR+UAtyiQ8/ZBJhG3DQ7
         tL9wRB6FhlpIJASRhmrGrHNGM5T8ScFQwkc8QBQuhGl5zweMc1YraqJCzQMzCPrmReyb
         YczA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798189476; x=1798794276;
        h=content-type:to:subject:message-id:date:from:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BJaLTzOgR3YE0WazEnHcVVdFMiXQKbWeSceu0/y9DJo=;
        b=G5JAsKi4knct4wjN/NfcKDYc6PzQ90/CVpsC7hJRkd9w8HQLW1TFcQMFrbpRvykvak
         CGKsxDAPpRQ2pxvv3caWRaAGFy9thFBw25x6pfr/6Lm7uOEB62zsugknQHSs+1riOOaj
         Q6W4YU48ftszcIISuyNg5QMCHH+aQE+QFq6FJ8kkvg9rIFWABe68oEwL/E3ooshqyox6
         IqlbpvRrs/Ih5XuuSB0NOk7l2UkrHNVKssOthCwsEdUUAaFrY8euOCLaFH5wHawzvqOu
         TD6Net1xL+yFVcLbv7I9+i+gZFPQGu5UV5gh6covRl0iCO8sriKIleEanVhprd+EfNyJ
         F9Yw==
X-Gm-Message-State: AB4q+uHWEOnqGBuNTKLisKEKrPCQVr7D2rUNDIC5NeZvmYOgYze7+4Cr
	hqDmYa1pdl5qQpTi3X57EQuBd9DPVEFLImPLC8jGPFNVOzVLvW1i0GSxAt3j2iCLpL7kA6lVpyD
	lkqW9PcGv+WNdr+91I7r3+B92TY3HTwvgTMZJBF26fg==
X-Gm-Gg: AZFdTZf9bRTkjNMRl9jsCTeBHPY7M2XfqFFN0IPBRRytIdVV2DtUdeVSwnB8psEwSmQ
	9tYBaPYW5jVRK6VDqigUuZKveSvjY5gzA+/1QgqW+uYHLo0WNXpja4p4OsxQtPyOhSAuvldb7eK
	daroBk7Lzb7VLfSX04e8VUXLAB8bPnQqUbQu4/79xR4ZgOtnNuJQ59HiCkgURT+P1UojsdX/cwY
	i2aG8hzm62ABSQAMdGhuOB4mokEi28djTiDj5jTgZF7RzZkq/5eYwGYpJ/ORN+cAPWTvdmZSQ2y
	ar0QBldsGhGYRHl0eFUGKfSCbfJowzfuNWnMRl1tnuM52UKGJ4WEhUJDQ9n4A40zvoJc99+l8kV
	gGnCsrAm7I1SwdjHf3gaSianFjerHDv8K3umKlWifDmpuuLZaOv25BbBeWfIB2d5KWeLlS3Y4te
	mbmCcPyPrEVX5LFm4yqcSYbL4gB+Nw33IONkAP7DfdgXWn8fNS01OEWQkH59/fvP9JJ3RlOFI1k
	b+hONRsU2l8urQvxMQFWtrBar4LbVgRBw==
X-Received: by 2002:a05:651c:1474:b0:3c4:6a3a:c6a1 with SMTP id
 38308e7fff4ca-3c46a4a0a73mr14801941fa.15.1798189475687; Fri, 25 Dec 2026
 01:04:35 -0800 (PST)
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Dimitri Kurashvili <dimakura@gmail.com>
Date: Fri, 25 Dec 2026 13:03:59 +0400
X-Gm-Features: Aa3M54qkS7yIhlRdWDI0Q1MnMK54hvBbo-aJ_3Cy8EC09Qzk9p-Fpxfd_0hStlo
Message-ID: <CAAe1NTGzu7aFqY3MGivE54PdbmEcHNBGTd-a6sMNODNpymbBXA@mail.gmail.com>
Subject: [BUG] reftable: writing another worktree's ref stores a name git
 cannot find
To: git@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Subject: [BUG] reftable: writing another worktree's ref stores a name
git cannot find
What did you do before the bug happened?

  git init --ref-format=reftable main
  cd main
  git commit --allow-empty -m one
  git worktree add ../linked
  git update-ref worktrees/linked/refs/bisect/good HEAD
  echo $?
  git rev-parse --verify worktrees/linked/refs/bisect/good
  git -C ../linked rev-parse --verify refs/bisect/good

What did you expect to happen?

update-ref exits with 0 and both rev-parse commands print the commit,
as they do with --ref-format=files.

What happened instead?

update-ref exits with 0, so the write looks successful, but the ref
cannot be read back: both rev-parse commands fail with
"fatal: Needed a single revision".

Anything else you want to add:

The ref is saved in the right table, the linked worktree's own, but
under its full name instead of the short one, refs/bisect/good, which
is what git looks for when reading:

  $ strings .git/worktrees/linked/reftable/*.ref | grep bisect
  worktrees/linked/refs/bisect/good

In v2.98.0 this happens in write_transaction_table() in
refs/reftable-backend.c, which writes u->refname as it was given.

The same happens the other way round, when the linked worktree writes
main-worktree/refs/bisect/bad.

Reproduced with 2.45.4, 2.56.1 and 2.98.0 on Linux. I found no earlier
report of this on the list.

If you agree this is a bug and nobody is working on it yet, I would
like to write the fix.
