Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797921348;
	b=Z8aEYEJLSCBFNPh2AZH8zwydyRtd3CPuWjbqX71GxkfTGUatbKtRguLFzeCY2WwFffX2
	 GwUhKiyKDQgJMNiNDmfYE0MOwVyP5RsSShLDzcGoN8FfNCpLcORkZ7Vvju9TqvyEcWFvz
	 0+1JUiih0fwhgpU6EcnekSvvFvilDT31+WX7YAIRXwIIfnwSlZ54r2Wsx5t8oi3NReRMt
	 N4vbZuWj864pX+ocfUdkjUMp+BUeiT17yhZxTCj86ZNRXlu9whD6PzOhIop7O26pbQ+yE
	 vl8LoNx5MzqPCa6y4CBQvmlgZO7ZqxS5uFRdsvjHNPBtlVRstQLyuirAwwaZzF7DVnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797921348;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=mipYrOyaAFB+472ZzGA3MWYvKy2GqevC2xtog040tio=;
	b=hTqX73VhTj4DQivEQc4s9n6D4rrZZvkGdkg8Dnlt+EnmX0CpcURSGM8xnOHQc5wwXaGL
	 tT65H1Fs4jffPqIAQm62hk63OGBrXUT+rc47iZDxcTJGr7aq6a70Pvs7QV8JZHuOiPvKE
	 s4Z1iKWPnV+N+TOmYGz3l6hxvmQ57wG69vtv6bYc27qsA8WZkheh17HzN6MWYAO0Mo7FM
	 zV0bBEGoA3a/hAsxOw4OUs58esNC0WsILHVjhyw8OEntgG281lQ8dif00VzdmCozci9Vf
	 oGNnWrKAfJTi7980ZhcyJ2o7Wjc40QL0d9hY4YagiC/4VpgOa6G0zngYLgOPjfzTO6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N94KnBML;
	arc=none smtp.remote-ip=209.85.215.172
Received: from mail-pg1-f172.google.com (mail-pg1-f172.google.com [209.85.215.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12D4D606A334
	for <git@vger.kernel.org>; Tue, 22 Dec 2026 06:35:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12D4D606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N94KnBML
Received: by mail-pg1-f172.google.com with SMTP id 41be03b00d2f7-ce146f2b8f9so216147a12.2
        for <git@vger.kernel.org>; Mon, 21 Dec 2026 22:35:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797921347; x=1798526147; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mipYrOyaAFB+472ZzGA3MWYvKy2GqevC2xtog040tio=;
        b=N94KnBMLrrIshA0rYBTiOkPba8eCQYM5Q7z6g0904uh5YVPtp3q+EuVhnjE17VMxm1
         fcfCnTg2B0HYLsrgS9rkqfUmCTCXj0ElcTCyQQjMnHk6u8XJ4cOpTnzHv+p6dLOVuT+R
         rIuN0ofZt4YzRF9thIC3If86/yDJNkqK+tN0ewhmuRves5xsBYoLojlevBCekNBbOVXM
         Y0l0bFIsMLt5gL44b8D53OWKZfokCO09ZxCEhssiHH9SRv7JCHUH6NMXFVmxibUjUhKA
         tW6y/6NHafHc2UU1GE2mluZmmWjxDeDbsbm+pKy9UgsbM0uCg31ojZtPCov+UggpgORl
         /O9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797921347; x=1798526147;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mipYrOyaAFB+472ZzGA3MWYvKy2GqevC2xtog040tio=;
        b=HL5qmqoQ4MjKp/7WNRP7Hg/BiKoHaWTE/5NSAhLH7toVVxOgJJ4HmNMWaiiwZZc+1W
         SSORPc6WbdgG39z4d65MdZMZnVataiQDlvG//g5dDCZ2xCqfK2CwZG1Zhzc6ZR+V0NcC
         tOnSNtRVcWG4YRGQEQhSrn/4fTF0eECjay2ViIrWzGLEp0B847ZvssB61oNmprOC2qlI
         ACnf1yc+doxQ4/qPEJHfs/Tzen9qofe9Loz7yrIF9EqMz3vBe354MY089ya3TeCeSFQw
         TzK30E+BSv3cXUwKTgjcjKKuGOkMAhdX3CqmdUt/uiPY2j+U9DhXPD4vtLfoF2DpAty8
         JFqg==
X-Gm-Message-State: AB4q+uF5vVkKD2D5fJUww09Hx9uZdoj0kiKIw8+Rh++jt6pI6Asgy7R/
	hk9rvyAIKBZPoGyT9b4gkKnq/mjyR7uAPIO7jMFAuUzHe+3FC9wA0WzjSktu7Rml
X-Gm-Gg: AZFdTZdLnwuBYT0769ncua3xEYk2vphIZjwNBGBwF0/sQ+paQclVBIEshVtUVo6iUS0
	W7oLP6G+oXSApRalyk5Og0vOD+r4Pns696V5Nh3eqY2G9bNVnH1avJTjbY2A3+LHiemqxBFs/eP
	vY2WPGE6Dc6fRAzypcZH47rMgE3D96RBZgsZP/ADV9F1uZPvQAGjn2G/cHPelMvdZ3L6E4w3vmu
	KTay2K7iq4seLmp2j+edsfeStVfGsGhdkLls1eW+/J/bNAoGGIHidQivm1yRWKyV53JCsOLdicU
	mYkTnF3ELwOphptwdUJMhOtulTtzuavbxwjoQLAVmRrAeMEKhhgHNDJ53gv06kC6ap32nOaqa+7
	kQ0E8wN1/hJV0Yzk0T6mhcDgNzHa4WGZOkUv578Ixs1BTbZBQRq7AHmOq9gywWkgjSo+FE9lrNy
	pFBV+sQDKYQ3YFc7gPBzf9G/9/tPdeUAzC9l0udOk1fhKDhp2JgOj80/PubUpWqnoaH5G9StSwq
	qj0jLITy7SPGurDJpjNYBThuJNU+bG+rYc/1N/uN9VZJ6gGjGar0/fW99RsXHwtwMz0rq++jh4Q
	zAxEjUfl82mUYcPLSIy0Q/jYsfbvvsQgEeHfvsmDVIZWLcw7SSjLJe8XNUtUF6/+NAwuPfkDUxe
	8hg4DCAdRMnRKOh0t64fj1zef1WPV+s6t0liTRP8=
X-Received: by 2002:a05:6a20:438f:b0:422:ec90:3c0a with SMTP id adf61e73a8af0-430de6f2908mr1280943637.61.1797921347403;
        Mon, 21 Dec 2026 22:35:47 -0800 (PST)
Received: from buddy ([2409:40d2:10b8:4e75:6781:54cf:bdc9:c0d5])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d156767sm7815781a12.21.2026.12.21.22.35.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 22:35:46 -0800 (PST)
From: Divyanshu Chandra <divyanshuchandra9027@gmail.com>
To: git@vger.kernel.org
Cc: gitster@pobox.com,
	avarab@gmail.com,
	claus.schneider@eficode.com,
	Divyanshu Chandra <divyanshuchandra9027@gmail.com>
Subject: [PATCH v2 0/2] t/lib-submodule-update.sh: use test_path_is_* helpers
Date: Tue, 22 Dec 2026 12:04:27 +0530
Message-ID: <20261222063429.74690-1-divyanshuchandra9027@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <xmqqwlp25fj3.fsf@gitster.g>
References: <xmqqwlp25fj3.fsf@gitster.g>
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

Thanks to Junio for clarifying why the two "if" conditionals should
stay as they are and for pointing out the two "! test -e sub1"
assertions just above the v1 hunk.

Patch 1/2 updates only the commit message to give the proper rationale
without changing any code. Patch 2/2 replaces the two standalone
"! test -e sub1" assertions with "test_path_is_missing sub1".


Divyanshu Chandra (2):
  t/lib-submodule-update.sh: use test_path_is_file instead of test -f
  t/lib-submodule-update.sh: use test_path_is_missing instead of ! test
    -e

 t/lib-submodule-update.sh | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

Range-diff against v1:
1:  2388c27e7d ! 1:  7f8fc5a427 t/lib-submodule-update.sh: use test_path_is_file instead of test -f
    @@ Commit message
         "test -f" assertions with "test_path_is_file" so that a missing file
         is reported clearly.
     
    -    Leave the two "test -f" checks inside "if" conditionals unchanged, as
    -    "test_path_is_file" is noisy when negated or used in normal branching.
    +    Leave the two "test -f" checks inside "if" conditionals unchanged:
    +    test_git_directory_exists() expects "sub1/.git" may or may not exist
    +    and branches on either case, so an assertion helper does not fit, and
    +    test_submodule_content() already reports the more targeted
    +    "Submodule $submodule is not populated" diagnostic.
     
         Signed-off-by: Divyanshu Chandra <divyanshuchandra9027@gmail.com>
     
-:  ---------- > 2:  173e507aa1 t/lib-submodule-update.sh: use test_path_is_missing instead of ! test -e
-- 
2.53.0

