Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=93.93.131.194
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798826650;
	b=Tntb5yuOLmbKlGkhbRqe8qdEg7XRf5zBuP4By0Z1yJzFNz5jHt1eFGYizE6TJZpxBWYN
	 J9nxu4RXX78IqZytDYvHXizy7y3G3hG1pEwx1MOZFpoTnAcPg3aimb8tKE8ODbD5u0gNB
	 94iEgvvPdrjYxS18aWt+p9Xu5JF01L9PfHAtygNEBBlS0W1kk5XxveIrfTYyszlC1AUJo
	 M+L0W6yRACb1mjxNZyi3hiP/j9Pi3DhRrSL0FR2ni4Eo04FluyHM4UTEDtb7NHycmdxfj
	 Itz3uf6ARna5RT44/LqMee/yu3DcV+xjPh0leC2Sg6eJAoj717YmPFzTboDfiJIfmXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798826650;
	h=DMARC-Filter:DKIM-Signature:Received:From:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-ID:Date:To:Cc:Subject:In-Reply-To:
	 References:X-Mailer:DKIM-Signature-Warning;
	bh=ZgyybKUO3yxlvA/Nv/J4slTUNoV53SYOHGAMP5wcoag=;
	b=wifRCj+qbh9FDU6hTOcHW1Zhnr0v7i63Q7fRLlcK9qUxPmdKSZRGZKbQW7TdpvJzAsux
	 LtgAvh23s8Orb36wLWQVy3S/veqOVbUIicowww3hPRxk9g10fE4aCDKagOBI01vF4HLA8
	 ihoRl5HHj7vSaqmfjG4fB852CbmPUAvlB8bovSTQdNhfSKAgDqVdPvc2/JzrI2I4K09gX
	 UIthVuuXEpogIwHsAcA6/Y+Sa08ECif3acDkNAOnXa85+pXPYpPoq7sBVgdblzCQyuWJ9
	 3w8Vu82l+Yv7YoDLYAu+P0+QeYVV8j207IWv1yt4ublOJmgNDeDoMn9+K4BdAxFvnqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chiark.greenend.org.uk;
	spf=pass smtp.mailfrom=chiark.greenend.org.uk;
	dkim=pass header.d=chiark.greenend.org.uk header.i=@chiark.greenend.org.uk header.a=rsa-sha256 header.s=d.chiark header.b=Jr8GPzYo;
	arc=none smtp.remote-ip=93.93.131.194
Received: from permutation-city.chiark.greenend.org.uk (permutation-city.chiark.greenend.org.uk [93.93.131.194])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74EFA606A31F
	for <git@vger.kernel.org>; Fri,  1 Jan 2027 18:04:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74EFA606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chiark.greenend.org.uk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chiark.greenend.org.uk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=chiark.greenend.org.uk header.i=@chiark.greenend.org.uk header.a=rsa-sha256 header.s=d.chiark header.b=Jr8GPzYo
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=chiark.greenend.org.uk; s=d.chiark; h=DKIM-Signature-Warning:References:
	In-Reply-To:Subject:Cc:To:Date:Message-ID:Content-Transfer-Encoding:
	Content-Type:MIME-Version:From:Subject:To:Date:Message-ID:
	Content-Transfer-Encoding:Content-Type:MIME-Version:From:Sender:Reply-To:Cc:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	DKIM-Signature-Warning; bh=ZgyybKUO3yxlvA/Nv/J4slTUNoV53SYOHGAMP5wcoag=; b=Jr
	8GPzYoglb3bs4Z5iOIuurPMICEsEWIV/u99TXwJ/Halh+vAVQiK8pTSIBj3iAde/3t2o7Ys8meYAE
	DR/Re1vgjUhFc+U7Gop56w03ZCMLqtUOMNuOc1IlvZqQRpB5GYD4Rf4aP1QGGsDC7yzuf6o8QIt4h
	U0hzK8Vj2WfJz92JpFq9oKfW0BizyOUEiiplcJ5P8yxl+nS2LInahQF3BNRo6I9mTE/W+0c2DPrLS
	NkF8vXieJrahaer4v8Ug0FHzds6ie1Iy8zi1eHwKt0sXQU4V3KsHgWS5YC5ylD768u4h+qc8Ll9lN
	cHSOWnH4fH91UaGWfhrNHskn6OyN7JJA==;
Received: by chiark.greenend.org.uk (Debian Exim 4.94.2 #2) with local
	(return-path ijackson@chiark.greenend.org.uk)
	id 1xjgyu-00077I-LL; Fri, 01 Jan 2027 18:04:00 +0000
From: Ian Jackson <ijackson@chiark.greenend.org.uk>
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
Content-Transfer-Encoding: 7bit
Message-ID: <27447.60048.603336.835346@chiark.greenend.org.uk>
Date: Fri, 1 Jan 2027 18:04:00 +0000
To: Jonathan Nieder <jrnieder@gmail.com>
Cc: Nicolas Sigounis <nicolas.sigounis@gmail.com>,
    git@vger.kernel.org,
    Paul Gevers <elbrus@debian.org>,
    Jeff King <peff@peff.net>,
    Adrian Ratiu <adrian.ratiu@collabora.com>
Subject: Re: git invokes hook scripts with SIGPIPE ignored
In-Reply-To: <azfiZKc1uG1DfxMu@google.com>
References: <27294.41562.886194.838010@chiark.greenend.org.uk>
	<CAGaRcztnmmkuZ7_caz98vfGVVVyDUcOsEpELJyqPQu4sBVoeeQ@mail.gmail.com>
	<azfiZKc1uG1DfxMu@google.com>
X-Mailer: VM 8.2.0b under 27.1 (x86_64-pc-linux-gnu)
DKIM-Signature-Warning: NOTE REGARDING DKIM KEY COMPROMISE https://www.chiark.greenend.org.uk/dkim-rotate/README.txt https://www.chiark.greenend.org.uk/dkim-rotate/ce/ce0a284c014bd0617193cd2ac25638d0.pem

Firstly, I should say that I haven't read the patch.

Jonathan Nieder writes ("Re: git invokes hook scripts with SIGPIPE ignored"):
> So, I think our "I think the root of the issue is that we should not
> be trying to propagate SIGPIPE to the child in this case at all"

For clarity: here I think "trying to propagate SIGPIPE to the child"
is speaking slightly loosely.  In the scenario in Debian bug #1147088
the SIGPIPE is experienced solely by the child.  There is no
propagation *of SIGPIPE itself*.  What is being propagated is the
*disposition* of SIGPIPE as SIG_IGN.

Reading the statement that way, it seems likely to be correct.

In a program that doesn't continue in the child after forking, but
rather execs, it is undesirable to exec the new program with
non-default signal dispositions.  (Continuing in the child after
forking is unusual.)

Resetting of SIGPIPE should be done in or near the central function(s)
that perform the exec/spawn.


I'm glad to see in this thread that it looks like this is going to be
fixed in git.

But I'm afraid I need to quibble about the rights and wrongs of the
Unix process API.

> Fundamentally that is a problem in the Unix signal handling model,
> that inheritance of signal disposition forces child processes to
> defend against an unexpected case.  I am personally of the view that
> it's hopeless to expect every parent process to work around this,

No, it is the parent's responsibility to ensure that the process
environment inherited by its children is sensible.

In practical terms, there are an untold number of possible inmherited
process properties, some of which aren't even available on every
platform.  It would be almost impossible for a program to try to reset
them all (and, in mnay cases quite undesirable).  Conversely, the
parent which sets some non-default property (such as, here, ignoring
SIGPIPE), knows what it has done, and can reset it before exec.

De jure, POSIX etc. say what any program is allowed to expect of its
environment.  There, un-ignored SIGPIPE is the default.  Therefore if
one invokes *any* program with non-default SIGPIPE, the program is not
obliged to operate correctly.

And, as a matter of lived tradition, this rule, that it is wrong to
invoke a nonconsenting program with non-default SIGPIPE disposition,
is not new.  It has exixsted forever.  git is merely the most recent
in a long line of programs where such bugs have arisen and then later
been fixed.  I can recall getting precisely this bug fixed in some
window system component in the 90s.

>   Hence I would recomment dgit (the motivating example) operating
> more defensively

Not ignoring SIGPIPE is necessary for even cat(1) to operate
correctly.  See my comments under DISCUSSION in
  https://bugs.debian.org/cgi-bin/bugreport.cgi?bug=1147088#5

One can hardly say that `cat` and `seq` and so on should all have code
to mess with SIGPIPE.

dgit is operating defensively by detecting this erroneous invocation
environment.  It is right for dgit to stop, rather than trying to fix
it up, because less careful prograams might malfunction.  The purpose
is to detect the bug.

> - after all, we can imagine a parent of the git
> process changing signal disposition, too.

That would be a bug in such a parent.  Just as cat and seq and dgit
are entitled to assume signals are unblocked and have the default
dispositions[1], so is git.

Ian.

[1] SIGHUP is a highly special case, due to nohup(1) etc.

-- 
Ian Jackson <ijackson@chiark.greenend.org.uk>   These opinions are my own.  

Pronouns: they/he.  If I emailed you from @fyvzl.net or @evade.org.uk,
that is a private address which bypasses my fierce spamfilter.
