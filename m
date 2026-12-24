Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798137296;
	b=ETNtGUUbZA0xeHTUi8/H/XZq416QCP5WveBcvFDgT9QDaZqsgXcBUEbyGvKFOU2/+u7J
	 mB79mJfUEqi3QKqQAdPZ3BP0Tv4YXQoZ0KFFXRw+urXx1gZEhEMFB/U3XdxJ2p9LyyvRq
	 wCmF278v2HV3peDkrZgJ3fbENmNqiQr1yiPErUeMEsvdiKqKGYCXGR4d24WxMFO6MXPjr
	 3dXgVfiL1jpqY8xZ4/7302C1mNtzbLuixWmAw3vDMJP0TzZPB69+CbUKxqaaU8580u/Ry
	 igHrDjYzznpMWWC2a9EnbSuSvnyg351LQw4Izk1dNRCCd09lqwa7zEDvgSGsmy7LkYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798137296;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=EA13EoBnbSdrN/M1IEx2jr50wcz/SX4ciPsr9mB99fE=;
	b=z9LGYRy3nH7Y5fMJgBVDfFoDVAjTAj644P0u8EiRYLoKuZmp0RxnuTwMHLd7IxCYFhEc
	 y7d0CW0l1zTIlieTToMm6hGgr3qXbNrLq6QGBysvJZi3m6Tv2FA7tT7eDph2axdj+5Nv5
	 rZZXJB1tZKNFQsG8gcWSN+i+u/llpGV7V6OKEK7OeVR+30wF1skvOJ8RqPuBlb5RYxMTg
	 UWI4il+92w1OranokVV2O68Pomu2q65+504XsbUnXlYqIWlYxt84+/L66Ft/qklPeTcKl
	 pTbHcm3mDQp7aotdeL4nJovOa8c9aut0+WImlZseAUpZ+UpkOBROfGH4AwZhyFT/w3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ePmPn6x3;
	arc=none smtp.remote-ip=209.85.215.176
Received: from mail-pg1-f176.google.com (mail-pg1-f176.google.com [209.85.215.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1FBD606A31A
	for <git@vger.kernel.org>; Thu, 24 Dec 2026 18:34:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1FBD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ePmPn6x3
Received: by mail-pg1-f176.google.com with SMTP id 41be03b00d2f7-ce1a8387e58so2702775a12.0
        for <git@vger.kernel.org>; Thu, 24 Dec 2026 10:34:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798137295; x=1798742095; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EA13EoBnbSdrN/M1IEx2jr50wcz/SX4ciPsr9mB99fE=;
        b=ePmPn6x3Br8QAU55hdh98eWb9g+zIF5Gcxg0T/EUuaYJrM97zAA6zb9oBQDwe6o0CS
         xIUAKXFIJQ9tOYVtF9LXt/VZssZOWciapyoNDUa9+/F+E2QUCXDlwly4K9dSwzp7JaqZ
         Yn/wQ8QK4NmD2aX640pBWDsgLqTRISIBBGwA8U147XHrnSFpq/NvEyq/A36IWebl7ScS
         FU6zB3GU1MUakN3+9s4vVhXbk5Tpx+4yqQWB9q/0PHU/3+o1DnDqI/SUiVAd5KNAPffd
         IqOdyMfDiRWihp5FX8zIJlrr46ZGs0p0xih6O/k369qKBXMq4esQ3T+cPHAzzQyOTaDk
         hw9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798137295; x=1798742095;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=EA13EoBnbSdrN/M1IEx2jr50wcz/SX4ciPsr9mB99fE=;
        b=t8Mm+o+jrd4iGXvWrAjtDhG30f0mGO+vka92dHaAcXrFs8Gt3KEjw0IEs1T1aH330Z
         TPDulVQDbbzF7c7AioSYoTNDkGs0BkroeWb3B8j+mKQSIyMu6uST5fG3pEN88uSEbLpr
         LQEbUS6d+RAamUyrPTTpvV312ehxOokXqygC3XLPkwjRxMO+YsSsGHUU5l13D5wUHF0a
         ToL3n97CNVT6X9LQBjckapKzuEPAlQ0ojw2wHv8vSl+uUoJX7U1HRipImEZFzpQ9GdmT
         QD4V/A9CeBcaGfSx3DAwSTpQFdABG1THcIlFbNl4CN/RLCEL2oJLWZWq4DA4FkIdVRup
         4WuQ==
X-Gm-Message-State: AB4q+uGgKzV8FAWSf87AEDez+H4t2LTzPRtVzGrwtHoXHAqOjR+xVv99
	PGAoNCJWC9Zg6Vu9GU9fFf3AlCZggHcRF+57T1U5mC2CbSjR77hmNmyM
X-Gm-Gg: AZFdTZffCVxPo+Wncrv917YsUk8FY9Lmqcf5Gwk9mfUgi5q65xt1LMIh7/HQNwy6FkV
	NGTU37x1/N8xI0FXa2tNtX1dp4VjXppPvZJ7erTDdBuOlkNuV28SNxmJ54I8WnDsZv4ZPFF31Cw
	WLiKCPxnagwY6wnKw7/VAMTJEM3BaAzxgHsE/Qd81tgtt9nh3CrJZaR8W8PSF6pLNrvhU2d/DTQ
	tMKFJFMw2lc3Ru/s/GaWwAgNMYQ/a2Q/DWIclFzCvv5Nl8FZR21YkKFcyGtiCLmSqKZalJlltBi
	+lTduNGgtJ4stkLeF5LwRpDmqu6IoA0bOnvf/4Spw4QQziey/CDJgYLVrYhY+A9UmBTff1MT4VD
	BprG/8+YhZpmiV2mh0sUSY122r3sfq7Z0IOpy0uzRHKS8EcCRbary3pzw96zHDMe2XwcLBXEmMH
	cPU7v7v/yV78uteHaaEYMSySFF4iYkp963hF81SpmfaE71Rguftr41cP0QN7QpikikzL+5Pjd0t
	KQXZhQdn1yfW+QKYh/efdiCkJ6DpFtPjm5SnTdeU/BYaHvpJ0ZT23ivB+pFo94lFIPxIbZ1sqmJ
	Oox4YMMJMhb7ApQrsPFC/zBXC6/uMGNmiWlXZgXlkzbnFv3ZEgk+2xw6T8hxFaKnSjXoKXU=
X-Received: by 2002:a17:90a:e7c3:b0:3b9:b95d:262e with SMTP id 98e67ed59e1d1-3bbbb7d4a22mr10381617a91.44.1798137294908;
        Thu, 24 Dec 2026 10:34:54 -0800 (PST)
Received: from aeron-host ([103.177.178.109])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb7a433861sm24104690a91.17.2026.12.24.10.34.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 10:34:54 -0800 (PST)
From: Abhishek Agarwal <agab0323@gmail.com>
To: Junio C Hamano <gitster@pobox.com>
Cc: git@vger.kernel.org,
	Juri Berlanda <juriberlanda@hotmail.com>,
	Patrick Steinhardt <ps@pks.im>
Subject: Re: [PATCH] shell: give custom commands their full path as argv[0] again
Date: Fri, 25 Dec 2026 00:03:43 +0530
Message-ID: <20261224183343.127822-1-agab0323@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <xmqq8q1e63d0.fsf@gitster.g>
References: <GVZP280MB117888E6E482D2BC9104E98ED8492@GVZP280MB1178.SWEP280.PROD.OUTLOOK.COM> <20261221130808.787818-1-agab0323@gmail.com> <xmqq8q1e63d0.fsf@gitster.g>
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

Junio C Hamano <gitster@pobox.com> writes:

> Patrick's leakfix was about preserving the contents of "prog", so
> replacing it with a new variable "cmd" (which uglily masks a separate
> "cmd" in the outer scope, though) was the only thing it should have
> done.  I do not see a good reason why it stopped overwriting
> user_argv[0] with the result of make_cmd().

OK, v2 will call it "cmdname", as in your sketch.

> If execv() returns on failure, cmd goes out of scope without free(cmd)
> before die("unrecognized command '%s'", argv[2]), which is technically a
> leak.  It is not nice to die with "unrecognized command" in the first
> place, as the failure was to execv() the command we did recognize.
>
> To fix them all, this block may need to become something like
>
> 	if (is_valid_cmd_name(user_argv[0])) {
> 		char *cmdname = make_cmd(user_argv[0]);
> 		user_argv[0] = cmdname;
> 		execv(user_argv[0], char *const *)user_argv);
> 		die_errno("execv failed: '%d'", cmdname);
> 	}
>
> perhaps?

Yup. A command without the executable bit is called "unrecognized"
now, which is no help at all.

One thing I noticed when I tried this: a command that does not exist
ends up in that die_errno() too. So "ssh git@example.com ls" would get
"No such file or directory" for a file below git-shell-commands, and
no longer "unrecognized command". The interactive mode tells the two
cases apart:

	git> nosuch
	unrecognized command 'nosuch'
	git> noexec
	fatal: cannot exec 'git-shell-commands/noexec': Permission denied

I would like "-c" to do the same, with the same wording:

	if (is_valid_cmd_name(user_argv[0])) {
		char *cmdname = make_cmd(user_argv[0]);

		user_argv[0] = cmdname;
		execv(cmdname, (char *const *)user_argv);
		if (errno != ENOENT)
			die_errno("cannot exec '%s'", cmdname);
		free(cmdname);
	}

With ENOENT it goes on to the "unrecognized command" that is there
today, and the free() takes care of the leak on that path. The
downside is that a dangling symlink and a script with a missing
interpreter give ENOENT too, so they would still be called
unrecognized.

I will send a v2 like that, with the argv[0] fix as 1/2 and the error
message as 2/2. If you would rather have the errno message for ENOENT
as well, I am fine with that too.

Thanks,
Abhishek
