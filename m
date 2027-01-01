Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798844125;
	b=JIcgJGVB8AnppzXKGNErhU/QUbPqjmkMTxfdAT9qtLvUR2YdhMmBlu/Zb31Dexc4FXYe
	 +uFVm8nHOXijFwviSYQp1+JCEpmVPnsrElCPBM0NWo4W42hNZUKmt3KOlqpkL5kFbbJUR
	 LV/c6x8uZ6dyjMnGwePTFt9xD/SgUxlnm4QJPZ4cVnLKGvtqGzp0d0RaLgrgT7x68N4SL
	 3lxRS/qrcbrPjgtCZCBd7b7hT34lHKZSY6OnKA8riG1ht7BZHF48cfnVOx+qDPK7Lidp+
	 YCoNE6VdiUAAeu8uBc0Zvk/zz2SiChsB9OVjtgcZ2M1IF1YVue3Oz+/US4upL3dHTbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798844125;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=NQVs+OOLIDd60aKbI8D5gy2p8Hf/mCIpiyRo0muzvcw=;
	b=3cFfp0t/4KRIujj6umFGVw2NjeJtZDyStXtc4SlgvgXFBi9hlxDN9Ly0YHRw6W84+Cy9
	 Lhkh/vrAEuaPcNquuTbToQyXDTQoQUwyTS4fsWUaVt33DQ/eyLaLaHi0s/JNfCSByNCyP
	 eF6IXerSbL8hKpc2CrIrgV0HBODz7YqXxqKdZ7pM02i7W0JvwmpZ62OQCgI6p9Qwe50M7
	 hgAfACu0GClTet4I0WDXOx3XDlcGEwD6twNaoffAisMrvpI/bkJiAT/Rm/k47qFgn7YrX
	 yy+iIVQr+S6uvAJCAb45ZrccB0PkdiLrz9RnV/ikxbz0TNf2XG7hBHGe3JJtJIDE5YQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vDsVDOPF;
	arc=none smtp.remote-ip=209.85.215.179
Received: from mail-pg1-f179.google.com (mail-pg1-f179.google.com [209.85.215.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D94EB606A31F
	for <git@vger.kernel.org>; Fri,  1 Jan 2027 22:55:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D94EB606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vDsVDOPF
Received: by mail-pg1-f179.google.com with SMTP id 41be03b00d2f7-ce48a9322f6so2961371a12.1
        for <git@vger.kernel.org>; Fri, 01 Jan 2027 14:55:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798844124; x=1799448924; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=NQVs+OOLIDd60aKbI8D5gy2p8Hf/mCIpiyRo0muzvcw=;
        b=vDsVDOPFIf9ucZSsgBnpbTK2qUPJjCmzxB08ruhGXhqzD8Zskxf/SjrOdwQ66Sa7db
         Jny5oUsMNqGjOG22atnTsZxSaP0vAhcsUGZ993zacpWSN1n9UdCS1lBldR643ITNnbwf
         Sj4hpwD8E0bt7ZeCdzEW5NAP0PMq0nlNJtDoYaCZvZaC4K3GHdxJ/ynW7zj/oD/X01Jr
         itzfIxN1hl0Y0kJ3Z4S7k4/M8Kwt9kEc+H5DNtNP7U0o5BP6HkvutYi30jsceFrzdO6S
         l0eTeiBEj+V+akVBYPPshhyCWwLz8mrLcX9TLKEMl9HDsIRGy1Zo3uKG+ij40C/0DZCo
         QhqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798844124; x=1799448924;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NQVs+OOLIDd60aKbI8D5gy2p8Hf/mCIpiyRo0muzvcw=;
        b=WZ6UIAItle03cqIzrbo99g5sCZisQ0u1o4zKGDcemRwID2qeLZ1qvosNyYt1xmUZzT
         n0gHtNopgsU8Khzn2sQ2EgYu7SbF5ccCKm0G/Ixl2CluMpqzl/+Tdm8Jw5xwNVmUNHpd
         8cP/jKVhRvg8iYz9+QWcSVKDOlvddal6XY24XEX793w/pAqe4k85whBKB2eNMPy/1ddb
         I/yBkbJRfjBDNNd0jYj/Aw/UOAPGfraKVAC72teGVvFJ0RogpITn9pGrvEH3An1fLGyr
         czfDsM0dPR+AAVkHBS5u+u9AUYiBTkOaRqlT2BxyK/labLRY2MotPWuQxWcc4dQEOKLq
         6wyQ==
X-Forwarded-Encrypted: i=1; AL+hErFTIrdTCoXHjUpD4iFX3LxXNRpWk0AaqzqxzI5C90RDjAbyDcJFGtLKNvx8oSQ9k9eGuSc=@vger.kernel.org
X-Gm-Message-State: AB4q+uEeET+MaR6MR3CvgBxq7OKFXLeIBlb9Jdnd6RxKBWan4Z99/auW
	jViuwBwuj/W2ms3da9WglpF7hfT7q6yfrWRcrvrwbfhBH0Bt1FeFHv5W
X-Gm-Gg: AZFdTZef3VmMFk8XeuazXMLeTpGrSVLBwQ656VqFs/y7Uwj09x339KuV9eqQ6wB41fC
	rkq7K6nLpmxLZaZ3B6kIpgYEpJZyXLVZCITooRO7s67OfdHvBbUrcRfryuNkjLeWE6ePk6mCtk9
	ipcMFEBUvj8iHsGzMxiz8rUGbQ93gFsSaI6tRkXbHFA9AIZBix8/+e7L1mOCAYmSG33rsrSBm9N
	C2eXJVZvaDX+SX+lKCAM7Drb9kXuZl86gtEdWZZVgF1JicOPo+SlKwnJ1DQIp2vlfCwCRTOHBfe
	gztQgahGJGSuh469twDJGKNHR95lz0CJRem6gZMaWKdWBQ0+LnR78UZwz1pjDdU9PQ4KLbwRh5S
	0UOXTlLURv6L1mQbWgNNRiO1X5lJtBIN6Q1LWeJJHGQmHW/FqMIynUwRZ4rVVoCQshyCrPyAKxh
	VlzAJXEzMIjBsLp4J5CzduB4vqKU0sIj5JMDlUrmjeiXHAaZIK0UIjsRyychuhchkf9NkkEiEEV
	ig71oq4aM4w6FFtKJMIjdemr7pzkgSFQ6HW0R0vlTs+GM/5dhbTkoeF/3KKqrltbn6zacdCOPtw
	aDTsj93NW3/+MeKBA9CGXhb7fwrD2ICYMFhI4ZLScvBlrYlZhb3qM8Jork7pjGzppF6UtBSshGE
	uyYB3CDKddooyjuibKKw6Zu22jUuqIvZwP4VgiBkirZe4CwU=
X-Received: by 2002:a05:6a21:e089:b0:42f:cdd0:a023 with SMTP id adf61e73a8af0-430dcc3fa31mr34223471637.19.1798844123989;
        Fri, 01 Jan 2027 14:55:23 -0800 (PST)
Received: from google.com (233.131.125.34.bc.googleusercontent.com. [34.125.131.233])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d153851sm28639400a12.19.2027.01.01.14.55.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 14:55:23 -0800 (PST)
Date: Fri, 1 Jan 2027 23:55:20 +0100
From: Jonathan Nieder <jrnieder@gmail.com>
To: Ian Jackson <ijackson@chiark.greenend.org.uk>
Cc: Nicolas Sigounis <nicolas.sigounis@gmail.com>, git@vger.kernel.org,
	Paul Gevers <elbrus@debian.org>, Jeff King <peff@peff.net>,
	Adrian Ratiu <adrian.ratiu@collabora.com>
Subject: [PATCH 0/3] Re: git invokes hook scripts with SIGPIPE ignored
Message-ID: <azguoXE0xfcm2UAs@google.com>
References: <27294.41562.886194.838010@chiark.greenend.org.uk>
 <CAGaRcztnmmkuZ7_caz98vfGVVVyDUcOsEpELJyqPQu4sBVoeeQ@mail.gmail.com>
 <azfiZKc1uG1DfxMu@google.com>
 <27447.60048.603336.835346@chiark.greenend.org.uk>
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <27447.60048.603336.835346@chiark.greenend.org.uk>

Hi,

Ian Jackson wrote:

> And, as a matter of lived tradition, this rule, that it is wrong to
> invoke a nonconsenting program with non-default SIGPIPE disposition,
> is not new.  It has exixsted forever.  git is merely the most recent
> in a long line of programs where such bugs have arisen and then later
> been fixed.  I can recall getting precisely this bug fixed in some
> window system component in the 90s.

This is precisely what I mean when I'm referring to this as a problem
in Unix's signal model.  The idea of nohup, and of ignoring SIGINT and
SIGSTOP for background processes, and so on, is really quite nice -
but then the other signals that can be ignored came along for the ride
and we're all dealing with the consequences.

So, for example git itself has the following in git_init():

	sanitize_stdfds();
	restore_sigpipe_to_default();

>> - after all, we can imagine a parent of the git
>> process changing signal disposition, too.
>
> That would be a bug in such a parent.

If the parent is a shell controlled by the end user, then at that
point I consider it a bug in execve instead of a bug in the shell.

Anyway, I've found this conversation (and especially [1]) very
helpful: how about this?

Jonathan Nieder (3):
  sigchain: separate ignore stack from handlers
  run-command: reset sigchain in child processes
  verify-commit: stop ignoring SIGPIPE globally

 add-patch.c                  |   4 +-
 builtin/fetch.c              |   4 +-
 builtin/receive-pack.c       |  12 ++---
 builtin/verify-commit.c      |   3 --
 connected.c                  |   4 +-
 convert.c                    |  12 ++---
 credential.c                 |   4 +-
 editor.c                     |   8 +--
 fetch-pack.c                 |   4 +-
 gpg-interface.c              |  18 ++++---
 parallel-checkout.c          |   4 +-
 run-command.c                |  19 +++----
 sigchain.c                   | 100 ++++++++++++++++++++++++++++++++---
 sigchain.h                   |  23 +++++++-
 sub-process.c                |   8 +--
 t/helper/test-proc-receive.c |   4 +-
 t/helper/test-sigchain.c     |  68 +++++++++++++++++++++---
 t/t0005-signals.sh           |  69 ++++++++++++++++++++++++
 t/t1800-hook.sh              |  55 +++++++++++++++++++
 t/t7510-signed-commit.sh     |  37 +++++++++++++
 trace2/tr2_dst.c             |   4 +-
 transport-helper.c           |   8 +--
 upload-pack.c                |   6 +--
 23 files changed, 399 insertions(+), 79 deletions(-)

[1] https://lore.kernel.org/git/20260408234236.GA2980392@coredump.intra.peff.net/
