Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798828166;
	b=26XSEUrqZJE+w8g99oNvVbk/vA8V3p8iWdzSnyk+/XVPf5c902hHlTWjPawNRDRkHDX8
	 0PHxote8Toyl8Wc7I16p6V5X1uZ361ZB6e4swGz1BqQhp5T58U8hel3pszc/0RYkDVVsh
	 3tjzjyX325Jfqt4Qy9L0dgPtcqadi3rCM/NDrYNqou9lDgC12JNS92Re6ETvrPZ8NubKI
	 8TCXR1KzkUvj7FVMJOaeUnOsPP88MCIZge7yOzil2aPKh4vQTy4GphV83lGUGsvbhP2hT
	 3izHHjPGl3qzPZQxUIDxzfH6u1e1qrcdBnNaz4q4S2ddey/ylvpRMiNYyxdev7WFiPQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798828166;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Content-Type;
	bh=kCr6hgAhePfM93v10cg6JZ3RljgTi+vRBMxEaJFSm6E=;
	b=WWZnBZlev5kWs0ube/9q/ucQTSXsmd9sWHSKB06KxwnulbfQeT7TZpkkrgCvJiAuXhQv
	 vS1lFYBTS9Y/kje3cPAMUnbTgy3Cc9fAZOQbw9Hgj57U6+IpSZZa3/qhkVDzUSfP4OWdK
	 nezP5vAgXmbl1aGJTytkWorSVcA1nxE6h3Hn6pNLcoDnViCYGYLlEVHhKtWXZb8hX4q37
	 80F2p1OFdm259oZ6vXZfC532MK3tj5UR0u+U6YwgT6SZcLcIVSegGFgdd3FaEApbzUm0t
	 HuM4R9jrxOAcWMGxcYSWa/q/3LARv6iUOZ0HnfERzpMpcQODn8Al6OztkZna9nPwGAQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A8IXrebU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.42
Received: from mail-ot1-f42.google.com (mail-ot1-f42.google.com [209.85.210.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3769C606A31F
	for <git@vger.kernel.org>; Fri,  1 Jan 2027 18:29:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3769C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A8IXrebU
Received: by mail-ot1-f42.google.com with SMTP id 46e09a7af769-86611ce2fabso5244259a34.0
        for <git@vger.kernel.org>; Fri, 01 Jan 2027 10:29:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798828165; cv=none;
        d=google.com; s=arc-20260327;
        b=QAfjX4MpJPOO9mNaUJ4Mor1CxVsYlgIYXXdm7o4lqAMwQuupz2vO93NQE+nsMuH3of
         wSI5vS8BFPp297onJqEmHUc3f7PFmvZbVTajoEEhamWj9l/AF6IiNxBvkTjZtt94iHz6
         TDpA/oZq8zpft22YUI165XESPOB6pzgR0oSSwhnjACtCdOnFD9LBGMvLejXaeNCxVldZ
         Oq0MDspQzRyk8bPRZ1LbK29XMzgC6jtB2wbGVDuChR/WzTIZO07Q+kUUmbNocX6C5eaP
         BgWht8ObvYSm0hh2ziuLeOjIPxb14QhD2MbCqHeXK5s9nu3hyw49SAybmIUzGghzN7gP
         u3xw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=kCr6hgAhePfM93v10cg6JZ3RljgTi+vRBMxEaJFSm6E=;
        fh=AdLvfp5rDLFEqEXBqPWoMWgsTSDK6pd8NZNu0VEubK4=;
        b=ogJn1Xm93T3FI7f3yGzOJreiZ2Tl/ddiq934Fv4CLqEkInGeBq6JzYRvIfuOq7JoES
         Q9BkC1QwakDhgsV2e/ESe3SmI990W5XoUif+iKfxhOueRO5yICWY1zzr3rfZLN8m7tFV
         Ju5Ar67Qwi0Ottbgni1KD4rG0aLFViZda+uTKCqXkKRtENzMUvpWGFgxkzmwbdFBlvTk
         t9KHWPfXlFAw/lDYQ7zNnyNRa04O5OX50ZM21JeIUTHXUSYt7qIe/z9Zjxa4K78Djnrt
         jFf4Us2atxszp078YVEO2aRW56QtPJ0qr/36YsgluM8SQCk+D0Nnj4nyOM3xQfIq9JMc
         MICQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798828165; x=1799432965; darn=vger.kernel.org;
        h=content-type:to:subject:message-id:date:from:mime-version:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=kCr6hgAhePfM93v10cg6JZ3RljgTi+vRBMxEaJFSm6E=;
        b=A8IXrebUEDLB6Y9Q+FztY7f7kdyjDkUuNQW+Cdb/RAuIfgSlPUSrwZaS0O/Z4a44fr
         30fQDi+X/RRTgVjAoTRJK1xylN7szk6WlkBip1OXjdHypaF1y8QmEtAJZjU4T1T1ivpS
         yWMRoUAPJ+n6kCT/MVIFgyQNOUdWcvNLqvYUDY6fUbhxlkgHCYaAfbcHSXeMG4uDN6kP
         KEObC9GqZO8RTtpiqPVwXCG6xNj8vtXcN4QjyR7a+74eofOCMd4JfqnvALZKdCJx/CzC
         IvBR+kAhu941qMNNZrhOP39wVZakEpb3ztjdFeyaRYtsJZtUytbQEGqzh05T0zeLdrWk
         SK0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798828165; x=1799432965;
        h=content-type:to:subject:message-id:date:from:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kCr6hgAhePfM93v10cg6JZ3RljgTi+vRBMxEaJFSm6E=;
        b=P5yAZPsMkzBKJGkb+5qeR7279DL91ZF4MAjbW7pfQDmzlwBUO2lo/bbrwYyGsPmyJZ
         zObL70QGbylfqIweJLH6lI92mi6HAs8Y4Rv5nHsz0oSTCQkquQHx7XYF+tv0np2WoG20
         aJyqyr/aW9uotdOetTXuJwVnY2sGQXE1vFECMuN0V1MuET1cP2sYXrgwWDj2gEm+Bmkp
         ciaxCGwGizKGSHkvZeAsHpODMjQiyzk5j9EBb3/v71iPMzQRlP7tyVhMqr8L5qzI1rib
         ZHnYmSmScq+C2w74aP0tH4ECBt/lcBikH1Xh8VYWwn07Lm1BWdXBqFyaLufJJ8yCEpP2
         hCbw==
X-Gm-Message-State: AB4q+uFtzqwy1ugdDhnpPOA4K1kcjkh4ahqFGYXaPebSp9IJ1gDesCuP
	y0cc1EsBEv6uP62Om3C0IVns+BHlWrV7LSw8dWEjfR/uZEAtNugaZjEhU4mqw64Sx4H3EeYOt6v
	bpS44dq0eus9ch49Pd4u92YhlkjuLa8oW8OA9dQw=
X-Gm-Gg: AZFdTZcIj4Dl+pmtQ/t6xgmGvNUs5CBFMKCT2l3XnJxPDgS83t1XKUSPiaVUGeFoNLd
	iJ3DmCMv6wYlg5T21cDIkXVz0iSTzqk4n035RPGYqzyid8X+OBZx+KBTGmg7ZrntvQuN2fiN6ND
	HgXAscnd9y+HHD5T6xLfACE/cpl39AG9r8C4zF+vq2XTDvhYUGIboci9961ZkUxyw6XqOSsLHSy
	4ozme9QhoSuTjEBe3PhIj4OrdfAw0D+QnWLIdwTf8kslkJDotepd/yDXZRfSWvaZ8sMu+saCH7F
	ll6C2pdSIIkadEVvcURva56tr8wCYjtLFRA1FyxjrMi9z7AwcG8lp0KIKm9f2bhb/VQUI1l6qaP
	pAZ8tOmomI6XRWmBramNSZSIOm/h/zvKwGqNXYfTzdbSouHR2ffvEJK3GBBmwgsomW2hjO7U/+R
	i2PnGCL1dpuZ2pPlQUkOw2J6kWoaCFq/f82+yDeNU1
X-Received: by 2002:a05:6820:6ae4:b0:71d:fa62:6f2 with SMTP id
 006d021491bc7-73ac3a39212mr24789399eaf.30.1798828165090; Fri, 01 Jan 2027
 10:29:25 -0800 (PST)
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Nene Tetteh <nenetetteh101@gmail.com>
Date: Fri, 1 Jan 2027 18:29:14 +0000
X-Gm-Features: Aa3M54pKBxSE9Yu9Nx0kTj150H_C0hhfrgPLT6m4Cd3vCcWuADMafYu2oNoa3RQ
Message-ID: <CA+Zku=01Hw4-nhheVWsUn76mcJMOc4EmUcooe=LiMdnMNnCGCQ@mail.gmail.com>
Subject: [QUESTION] t: when should ! test -f become test_path_is_missing?
To: git@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi,

I'm new to the Git codebase and studying the "modernize test path
checking" microproject (replacing raw path checks with the test helpers
described in t/README).

For the positive case the mapping seems clear:

  test -f foo  ->  test_path_is_file foo

Both check for a regular file (-f), and the helper adds the test
framework's normal failure message.

I am unsure about the negative case:

  ! test -f foo  ->  test_path_is_missing foo   (?)

These look similar, but they are not identical:

  - "! test -f foo" means "foo is not a regular file".
    It passes when foo is missing, but it also passes when foo exists as
    something else (for example a directory).

  - "test_path_is_missing foo" checks "! -e foo" (per
    t/test-lib-functions.sh), which means "nothing exists at foo at all".
    It would fail if a directory named foo was left behind.

In most tests I looked at, the intent seems to be "this path should be
completely gone", so test_path_is_missing looks like the right helper
(and stricter). But because it is not a literal 1:1 replacement, I wanted
to confirm the preferred rule of thumb:

1. For a test assertion that expects a path to be absent, is
   "! test -f foo" -> "test_path_is_missing foo" the preferred
   conversion, even though it also rejects a leftover non-file path?

2. Should raw "test -f" / "! test -f" be left unchanged when it is not a
   test assertion? For example:
   - control flow / setup, such as the lazy-create guard in
     t/t0027-auto-crlf.sh:
       test -f "$1".expect || tr ... >"$1".expect
   - a check running inside a spawned "sh -c" that does not have the
     test-lib helper functions loaded

(The microproject notes say to convert only checks that are assertions,
not flow control; I am mainly asking about the -f vs -e semantic
difference in assertion cases.)

For context, the easy positive/assertion case I had in mind is
t/t0007-git-var.sh:159:

  [A-Z]:/*/sh.exe) test -f "$shellpath";;

which I think can become:

  [A-Z]:/*/sh.exe) test_path_is_file "$shellpath";;

Thanks,
Nene Tetteh
