Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798342351;
	b=EkTzwbNeoUcrILEq4/zDy3XGytCLe6V2Gxv3jIXnQWTCvig95aknwCIKDRyqcgNU29qz
	 c8Fmvsmz5GeGw9gnlGlN9vV4JLXRSOAvKDW8Zlvh73Eb4720/JXYZ57cxsXF1LVPGS8ZJ
	 N/4NIYeRHQnwEQ7fYRzX1DYWXCRZL6x9MXUGkxb9VWQkQ0mMY9jOmuwOpEit6vpVplCKd
	 M9TChaKAhd4qeuXsxT8ununWbrMETo2nhNp7/iXLf4UK8BMpObVhRqmt+jnMwjIgojWom
	 rU2WtENoYG0cumKsNj3QXQEO46QiJD8UMTrYbIXYP0s6/e/QSMIA4RknXQM248fh86w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798342351;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=jt7o2UJfGv1f2Zo0nGfugR09wWbeToRQi6W+IEa+nLs=;
	b=002UjcPnAFTgOF+SOLN8S0HAYPl/pkmVobdcnnhg2KaN9FBIrf9aAR6J6hBaY+Qj+4ZZ
	 77fcoNlJpcd149ZpVNypRDCTVU89VQbb8aS63xR6DeuiATfV0nyhy1gsYpwmcHPdsqGAD
	 n+IWmyUY2TCAnhNTkDDhpB4YDQQ5hHCwB1a+RX8y6zIdXz2AtZDA4uKHDnKrYaMZ/kiUK
	 hDYhJEBTXxTSwokl0OqE5SWDQ7YPNVVWUHIB0HMTciM12aXtD3h7wwYHaqZdskaPlzj48
	 2hev10BqEHgb2YS9fnEVCBjXncyKz7TPURm1toiHTEhnR/P6h7NOKeghQNDOI+z/v9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kxGALi5G;
	arc=none smtp.remote-ip=209.85.216.43
Received: from mail-pj1-f43.google.com (mail-pj1-f43.google.com [209.85.216.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7819C606A31A
	for <git@vger.kernel.org>; Sun, 27 Dec 2026 03:32:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7819C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kxGALi5G
Received: by mail-pj1-f43.google.com with SMTP id 98e67ed59e1d1-3b9c1371301so1976306a91.3
        for <git@vger.kernel.org>; Sat, 26 Dec 2026 19:32:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798342351; x=1798947151; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jt7o2UJfGv1f2Zo0nGfugR09wWbeToRQi6W+IEa+nLs=;
        b=kxGALi5GvqecYKDAbVBdL7phrBuc/Z4INc4to7PF1hSjfcZ/9T0iFEnQMg1JsP3FNM
         EQKQykiDhC35aECSf24gF2Ko8vmMWJMj/28mXoWKb/odbZD+qE7/I5wE9IQ6WoCgkbIC
         SeOAVV+fqMTZMDIVhgSZ12zQ1Q9DZ2fX60Xw0V0GW0R2D3H/7UL6wv/McRuS8IGXNCbr
         Z9JUz8PjqGu5bxEGoji5+6a9ZTXVnA4f8n3B19Em/LBebChdxG3hB4PL30nF+A5nxDJ4
         DWhLBpARLA5BcC45a7ezMyctciCY9lypMNm2F8DUoDx3fJ4307zr2Rp8Np8rW7Wcr/L1
         VxyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798342351; x=1798947151;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jt7o2UJfGv1f2Zo0nGfugR09wWbeToRQi6W+IEa+nLs=;
        b=O82M86UrxJP6zBPxh3UosrLGMtpA5KY+SBfnr6xIYFDPMrVvg8MdjBRm7tEG4LWdw1
         yl071BgOuikfKc/alcYSzZKz9HPBQ6AOWAkfJ0UU9nqUWrBA5ruJdJhItvZwEu7WKSXi
         sZlZjFGH1FDcgp7AwEzjTsk7Pa2ag7F0BUu6dKUNiHHhvZ7S49nwSZGRo60oj/jLTHDX
         1ePIYPB0SebfpeAoFpFjbhfsRnQZlRkTsc1l7CN/MqTB/pQzyoSrdWwtsUPOtXYn7syd
         7mEl7l4Mp9YZbYaJqH1/Xq7f/k9XWSuGSougEgonMrzYNSNF489myvz9bpz0LDiPltzx
         fY0w==
X-Gm-Message-State: AB4q+uHhBzCGyCZdpK3KoP1bzJ4trA+qCDE4e4dm2b2cKBGHWZ4uevt9
	mYuu+HlKQmr8k+ZnhlI2v0c/gS3aHvYRQreosWSfoJMLTcGlaGeOZtpi1xE7cPno
X-Gm-Gg: AZFdTZcGYmKse/ZS8L6hgtbvW902XJEW0yqb7F03tb8lCon+tsXx/i7OQQOe5s/jBnL
	unf8wK5HhFI9SqYqt/wWO2dhhn5mrbDI/unzQ6zu5Az8MKXmVKI6HI4utxfQM59tKZyeTz9jUb9
	jQJf/iObEEq/6CO0TVfXuXq1el9tngfp0NHe5fJppjXPuETts8tiTSfK/UIyhy96j9XYCxmC4Bo
	dwlqvZaza/Xg79c1jIKuMxI2ZesdxMgwoDRT1HjUKNcJtO/edHedbVtvYoc2W0fnFoBdEBxBBkd
	wwZhdvPxD+b4LE0dGqxwFbpoXIvTJgwc74pagpyc7ceNqSCLWa/fVZG/xZYAeF7oX0EFxcBllWX
	WF06Nnn0oXtI28r6E10B+9petox3P+9ak5LQSidFP4Nuh4GiJkZfF1BPfvv55vnlchYfBunsLTt
	c6jZHz45dgJVLKbfzR1+oUwTJDxdNadRxlpLHUw4/AHXQfBiC0su5azMuKSURR4YQAYJia2tQfH
	KFoJnbWzItEEvBtEyZsrNr3qYC5KNiVFnCHmFjs3ghUQp49UbgN+THOTMT/s08h3UFK76dzMiT6
	kSfFsYPsfgWlUCHBlAKAZjdpWuiqmoCmSbu4nM4OgW1DYvaMfDbRmiW5sP2+yHC5z8lIbGsd
X-Received: by 2002:a17:90b:2ed0:b0:3b9:be4d:1113 with SMTP id 98e67ed59e1d1-3bbbb486bf5mr11098465a91.12.1798342350567;
        Sat, 26 Dec 2026 19:32:30 -0800 (PST)
Received: from aeron-host ([103.177.178.109])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bae938e379sm20220251a91.4.2026.12.26.19.32.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 19:32:30 -0800 (PST)
From: Abhishek Agarwal <agab0323@gmail.com>
To: git@vger.kernel.org
Cc: Junio C Hamano <gitster@pobox.com>,
	Juri Berlanda <juriberlanda@hotmail.com>,
	Patrick Steinhardt <ps@pks.im>
Subject: [PATCH v2 0/2] shell: custom command argv[0] and error message fixes
Date: Sun, 27 Dec 2026 09:01:37 +0530
Message-ID: <20261227033139.91818-1-agab0323@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221130808.787818-1-agab0323@gmail.com>
References: <20261221130808.787818-1-agab0323@gmail.com>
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

Since 2.48, "git shell -c" gives a custom command only its name as
argv[0], and no longer the path "git-shell-commands/<name>". Juri
reported that Gitea, run through a symlink in that directory, does
not work anymore with Git 2.53 [1].

1/2 is the fix from v1. 2/2 is new and comes from Junio's review [2].

Changes since v1:

 - 1/2: the variable that holds the path is called "cmdname" now, so
   it no longer shadows the "cmd" of cmd_main(). The log message
   mentions it, and says more clearly what the test does. Two style
   fixes on the same lines: a blank line after the declaration, and
   no space after the cast. The test is unchanged.

 - 2/2 (new): if execv() of a custom command fails with anything but
   ENOENT, die with that error, and not with "unrecognized command".
   It also frees the path that was leaked on the way to that message.

2/2 differs from Junio's sketch in two ways. The message says "cannot
exec '%s'", which is what run_command() prints for the same failure
in the interactive mode. And it keeps "unrecognized command" for
ENOENT instead of reporting the errno for every failure, because that
is what somebody gets for trying a command that is not offered, and
the old message looks more useful to me there. The interactive mode
does the same. The price is that a dangling symlink or a script with a
missing interpreter is still called unrecognized. If the errno message
is preferred everywhere, that is a small change.

I made it two patches so that the regression fix stands on its own.

Like v1, this is based on v2.56.1. t9850 passes after each patch, also
on top of v2.98.0 in a SANITIZE=leak build.

[1] https://lore.kernel.org/git/GVZP280MB117888E6E482D2BC9104E98ED8492@GVZP280MB1178.SWEP280.PROD.OUTLOOK.COM/
[2] https://lore.kernel.org/git/xmqq8q1e63d0.fsf@gitster.g/

Abhishek Agarwal (2):
  shell: give custom commands their full path as argv[0] again
  shell: say why a custom command cannot be run

 shell.c          |  9 +++++++--
 t/t9850-shell.sh | 22 ++++++++++++++++++++++
 2 files changed, 29 insertions(+), 2 deletions(-)

Range-diff against v1:
1:  197203223d ! 1:  7e55bc237c shell: give custom commands their full path as argv[0] again
    @@ Commit message
         Put the full path back into user_argv[0]. Leave "prog" alone, so the
         leak stays fixed.
     
    +    While at it, rename the variable that holds the path from "cmd" to
    +    "cmdname", so that it no longer shadows the "cmd" that cmd_main()
    +    already has.
    +
         The tests that run custom commands use scripts, which see their own
         path as $0 whatever argv[0] is, so they did not notice. The new test
    -    lets the shell binary print its argv[0] instead.
    +    uses a symlink to $SHELL_PATH as the custom command instead, and lets
    +    that print its argv[0].
     
         Reported-by: Juri Berlanda <juriberlanda@hotmail.com>
    +    Helped-by: Junio C Hamano <gitster@pobox.com>
     
      ## shell.c ##
     @@ shell.c: int cmd_main(int argc, const char **argv)
    + 	count = split_cmdline(prog, &user_argv);
      	if (count >= 0) {
      		if (is_valid_cmd_name(user_argv[0])) {
    - 			char *cmd = make_cmd(user_argv[0]);
    -+			user_argv[0] = cmd;
    - 			execv(cmd, (char *const *) user_argv);
    +-			char *cmd = make_cmd(user_argv[0]);
    +-			execv(cmd, (char *const *) user_argv);
    ++			char *cmdname = make_cmd(user_argv[0]);
    ++
    ++			user_argv[0] = cmdname;
    ++			execv(cmdname, (char *const *)user_argv);
      		}
      		free(prog);
    + 		free(user_argv);
     
      ## t/t9850-shell.sh ##
     @@ t/t9850-shell.sh: test_expect_success 'shell complains of overlong commands' '
-:  ---------- > 2:  633b480f4c shell: say why a custom command cannot be run

base-commit: 03b41523c576f26ad34085378717a0c1b287470f
-- 
2.56.1

