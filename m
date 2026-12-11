Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.151
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796953567;
	b=j2eJBcZIHpTbGIz6ohcrZE1p1WFWVD6fUf+UITmJ/P6HOIPck6CrXF9zP1idiblhk+Qm
	 7bUjoIbD6rDto/wgu2GZe/A43vvK1Fg8JNpHZIT2CrsATe0NCpovRyL2k8/9pq4p+n8GC
	 RnkyJOeqq58yxntMBdD+6wWBXKWuQT51HVWY8JutNYMUBJHRQhL8WSrLIt0+iQuxw9VSS
	 INwXZBAogRzNaH46t9Ax4qj/vRZtPG56ZxDtdosUmOsg6gH+qMxjWPxzVcuwhjCm8fnbD
	 XY6ILU83ZvlBXOcYxyQHDrBlRxAJwLwkCnGoMCexOCgLKEYNXLYj2X08cymjHMX986w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796953567;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=uKGILUaKymXmv/Qob8WjrvKQPtGGRr7mBisuDMw8iIA=;
	b=Gp4dMThTDQUSa04Th9WH6RFa9+drGNup0Y/1dHo7qJRYQoEHTG2wHuEgIWQXq4WoXiOt
	 zaGGwDzW7FEX7p/BGr9MmuOgYAdSokonr0nMFDC/kAEzOZSEVzeF5vS46brI/5rr9HMkB
	 2iT4/vh5xGmMJ+2ymfZ4uHi3fg1UWOQexerG+wfTZGjkhcsp0CfW4K9lAnH8NoR0429/N
	 QAvIGK/X3XfpdRk6vKyyGo9UwQObdQOY3C6krE3tYIPjgo5s/TYlbZfg5Gz4eBdlmRVpb
	 5JjJrKTaZjIGRGwbrkASrjd/Rxn8rEZKTESL3DKaSKzP3PbrpzsxB+cpWUHZ64z92GA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b="YhPft/jd";
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=j3czJYmC;
	arc=none smtp.remote-ip=103.168.172.151
Received: from fout-a8-smtp.messagingengine.com (fout-a8-smtp.messagingengine.com [103.168.172.151])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 221FB606A31D
	for <git@vger.kernel.org>; Fri, 11 Dec 2026 01:46:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 221FB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=YhPft/jd;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=j3czJYmC
Received: from phl-compute-03.internal (phl-compute-03.internal [10.202.2.43])
	by mailfout.phl.internal (Postfix) with ESMTP id 566D3EC0359
	for <git@vger.kernel.org>; Thu, 10 Dec 2026 20:46:06 -0500 (EST)
Received: from phl-frontend-01 ([10.202.2.160])
  by phl-compute-03.internal (MEProxy); Thu, 10 Dec 2026 20:46:06 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1796953566; x=1797039966; bh=uKGILUaKym
	Xmv/Qob8WjrvKQPtGGRr7mBisuDMw8iIA=; b=YhPft/jdLnkUfVPUMXXMAep+qO
	fSXoQs8HSs7zObBz8aWyhG2As8xZNivgYvEDUbdAr6qGbv62k4nvt+zmpWiTj8fE
	13s7psWaMkO+Z+Zuj0+A4vDKu7b+BGhdVF/7VtijNZ+tyPVRFYMJaz4Jp8Dyj7Pc
	s09jmBK823eS6QobZE1RweL+g1s8Hg0IQdMH9dE3eCZERACkabXtR5o5wcSwK7lH
	aY7giX1T+SVKTnQOIYyHvqYxtLq01n4JPo0U6A9ygXeX0hh5KTaGxuEs6bl6HbuA
	gt89jWpHgNRCtRQrpr2qUKee9zEf/R5USHGtAJINVsl1548miQ6YE/9GDCOg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1796953566; x=1797039966; bh=uKGILUaKymXmv/Qob8WjrvKQPtGGRr7mBis
	uDMw8iIA=; b=j3czJYmCEljhxZeK8PCEfeEisfw1U39VWizQWRMqj61QurW8Mbm
	UDB8U9y5TAHi2k7SPvqpePVYfJ99p85ZCY/5CzGB+0gyHRNly7hF6Sj/8qbz016Y
	upXCkVyR9lCFQcdQcPjvtefRV4fGi7DZZgXWryOc0YNt9fdBk4wu3EGDKzz0y3hp
	ZzCqHRIkAvHtGJsm+FEXj6mcm4NnziAHxTjNpCUE7FBeL7LEVRmVXpnqcbsXdEvf
	buP82eWtSFZXDD1zgA/qNLD7WxLeE8g6jwzWJxdqbBg3MBC/DESVhblHMyBkPLmH
	1F9toJfc2N6gi5d+hddziQPTWHz41oL3bSA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796953566; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:qfRyB7k79qRxBOSygmaCMsaje+E3ijfII5OaAmKUUU/7kEi
	GG12k91U4sAesxiUdmofCECaXOzEnFkIV6tAQH2lS/cy7nlKLh6BPHimcN93Yo9z
	LMIab1jXjZtU3R30HmisSgy/pt7O704oB2qshTNyJ6f6vxMBcq/RhFwUdt+0RSCY
	gLwE1glLATIOw7KAKZrAZLKsFBsyVK/vUrko0wJ2Vece65K2GZZjrTtUk9IsbhLg
	5jHL6AwxS6xSgceHrgTOp1O5tG55xbdM02QZa4w5qYD0KKJWLmxJHsJVaN5nG0rw
	d5rmNSr6dXIP1jx7iWhjA8kNpEEFNRq1BvUPT9Q==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:VuLxONZTpF8fAxru18owFHDxGFO0DHWZTedBXkHGgY8=:HrbG6OXUUGQe9TnjjQ2BFDmpmNrnjc4ZWDcxFJX5BDA=;
X-ME-Sender: <xms:3lUba12JFsTkybBK4OwJW2D75xwTofEPgk9S6xAYXXLsre7wDV6EAg>
    <xme:3lUbazHL7Gfj8DULvZphhtcY5o4zhKCZ0O_9-5ndVHef847-LdpVOkML8HffpEh5T
    -_-jGNOdzSZSj2vD7wXG1HisHI8Dw7IDgef_FJQRXBF4ZfpUWqVCQ>
X-ME-Received: <xmr:3lUba66XdjvND6L4c4eC6RAa6N6B6obMOI40QNklimxoMy-RJX3-mDrjXKyTq1TsLhH6uIlnJlEK5QOtWL5xmbHFNIEPkZKheXS9>
X-ME-Proxy-Cause: dmFkZTEAp+Bi2hsUxVRE3NQrypT7pgkcNzIT4Va7JRZXvPzEKR9w8tglusXGT/jG4jSHDS
    Tr1Afm+b+MeSGsaW9Ca/4lMcTdLU3l6+LC6a1RRkwkNXDN0RHZxoKJYXPKZFEpJhNzZPvG
    kcYmDRv3j7E9tdJF47G5ysO7zgQx1GSmZ+b4V5gvUSm+Qg3iZ8AyfBkbVOxvqgjGX/AVcr
    F0nirbgaOnTNIE7X95F0NP8F6OKuJl1OhGrYIcii32tNGoCZtuBCEeM2JtRyluOlvX0QeU
    xeevLuDavpBOE8/dVJ9ZoTKDnpSMR4HYODox/sLDLaWIVlhviWp2bzXD2UQu8dHXwLRtR8
    xBjdrgH78Xv/jhi8VZdtux5/tKCoqdnbDcirT9hEjIKwZFgUwQXRZSPnuQRafxYbzf8GyM
    eN+Nq9VA3tmiVoSfTMQHmFQ1H70TkGp1JwlbxuJ2CPRJm9RXwAP7GB3N7/asuU1D0YoAqg
    n0ogniVGrsvRa2Ytwmerk5bxDkqtnehAMLAa3Ao3x5GiAXnBD8uih8efxWmCMMFMz3Qirl
    QPTo/u6lp4R+V6G+rmmxRwm+C5pjzIQQ5lY+sgMgGC18itP/tQZEKnJ1VjP4QtR7Fyrl/E
    rkihp/ZD6rK4w3XjBPKJwImZJ6M04Gqt6B/5t4sZgioLVbvOpLuivl8c8s/Q
X-ME-Proxy: <xmx:3lUbaxv3TG9aUg8hnkkrrkVIqI8sETgWP3WUL0NbkFTtrdzfuGgSGQ>
    <xmx:3lUbaz6u7G2Y-vZedAARf7YK7aQVeXboBRWVIGfZ9ULQ96NXiu2aKg>
    <xmx:3lUba0UyECbuE7O_YLYgPLoBYGHxBJnIO_4gLVuS_Z--3tQRjykBlQ>
    <xmx:3lUba994lnen6HTycelYBPuNx9h-vFCJ6Hc6y8Uxm3gX6DEwd7jAUg>
    <xmx:3lUba4Qj9Q8XKVlNJmDrnBjH6mTNIwKBHhNq_EhXjaY4bZJeGyUzr0Vy>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Thu,
 10 Dec 2026 20:46:05 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: "Johannes Schindelin via GitGitGadget" <gitgitgadget@gmail.com>
Cc: git@vger.kernel.org,  Johannes Schindelin <johannes.schindelin@gmx.de>
Subject: Re: [PATCH] ci: download JGit from Google's copy of Maven Central
 first
In-Reply-To: <pull.2359.git.1796920484833.gitgitgadget@gmail.com> (Johannes
	Schindelin via GitGitGadget's message of "Thu, 10 Dec 2026 16:34:44
	+0000")
References: <pull.2359.git.1796920484833.gitgitgadget@gmail.com>
Date: Fri, 11 Dec 2026 10:46:04 +0900
Message-ID: <xmqqy09wfv37.fsf@gitster.g>
User-Agent: Gnus/5.13 (Gnus v5.13)
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

"Johannes Schindelin via GitGitGadget" <gitgitgadget@gmail.com> writes:

> From: Johannes Schindelin <johannes.schindelin@gmx.de>
>
> In Git for Windows' CI, 8 of the last 40 runs had an Ubuntu job fail
> because JGit could not be downloaded from repo1.maven.org. `wget` exited
> with code 8, which means that the server answered with an HTTP error.
> Since `wget` runs with `--quiet`, the logs did not say which error.
>
> An experiment that let `wget` report its errors showed the cause at the
> next failure
> (https://github.com/git-for-windows/git/actions/runs/48495129428/job/148975555812):
>
>     https://repo1.maven.org/maven2/org/eclipse/jgit/org.eclipse.jgit.pgm/6.8.0.202311291450-r/org.eclipse.jgit.pgm-6.8.0.202311291450-r.sh:
>     2026-12-10 07:38:50 ERROR 429: Too Many Requests.
>
> Maven Central therefore limits downloads from the network that GitHub's
> CI machines run on. Sonatype documents that these blocks start short but
> keep coming back and get longer, up to 30 days, as long as the heavy use
> continues (https://central.sonatype.org/faq/429-error/). Every Ubuntu
> job downloads the 27 MB file anew, and retrying would only add more
> downloads from Maven Central.
>
> Google keeps a copy of Maven Central
> (https://storage-download.googleapis.com/maven-central/index.html). The
> file there is identical to the one on Maven Central (same SHA-256) and
> matches the SHA-1 checksum that Maven Central publishes for it. So
> download it from Google's copy first. Since that page says the copy is
> not an officially supported Google product, still fall back to Maven
> Central when the download from Google's copy fails.
>
> Signed-off-by: Johannes Schindelin <johannes.schindelin@gmx.de>
> ---
>     ci: download JGit from Google's copy of Maven Central first

Makes sense.  Improving CI reliability is always welcome.

Thanks.


>
> Published-As: https://github.com/gitgitgadget/git/releases/tag/pr-2359%2Fdscho%2Fci-jgit-from-google-mirror-v1
> Fetch-It-Via: git fetch https://github.com/gitgitgadget/git pr-2359/dscho/ci-jgit-from-google-mirror-v1
> Pull-Request: https://github.com/gitgitgadget/git/pull/2359
>
>  ci/install-dependencies.sh | 6 +++++-
>  1 file changed, 5 insertions(+), 1 deletion(-)
>
> diff --git a/ci/install-dependencies.sh b/ci/install-dependencies.sh
> index d35c64102e..c2ba6bc6b2 100755
> --- a/ci/install-dependencies.sh
> +++ b/ci/install-dependencies.sh
> @@ -9,7 +9,9 @@ begin_group "Install dependencies"
>  
>  P4WHENCE=https://cdist2.perforce.com/perforce/r23.2
>  LFSWHENCE=https://github.com/github/git-lfs/releases/download/v$LINUX_GIT_LFS_VERSION
> -JGITWHENCE=https://repo1.maven.org/maven2/org/eclipse/jgit/org.eclipse.jgit.pgm/6.8.0.202311291450-r/org.eclipse.jgit.pgm-6.8.0.202311291450-r.sh
> +JGITPATH=maven2/org/eclipse/jgit/org.eclipse.jgit.pgm/6.8.0.202311291450-r/org.eclipse.jgit.pgm-6.8.0.202311291450-r.sh
> +JGITMIRROR=https://maven-central.storage-download.googleapis.com/$JGITPATH
> +JGITWHENCE=https://repo1.maven.org/$JGITPATH
>  CARGO_MSRV_VERSION=0.18.4
>  CARGO_MSRV_WHENCE=https://github.com/foresterre/cargo-msrv/releases/download/v$CARGO_MSRV_VERSION/cargo-msrv-x86_64-unknown-linux-musl-v$CARGO_MSRV_VERSION.tgz
>  
> @@ -109,6 +111,8 @@ ubuntu-*|i386/ubuntu-*|debian-*)
>  		echo "$(tput setaf 6)Git-LFS Version$(tput sgr0)"
>  		git-lfs version
>  
> +		wget --quiet "$JGITMIRROR" \
> +			--output-document="$CUSTOM_PATH/jgit" ||
>  		wget --quiet "$JGITWHENCE" --output-document="$CUSTOM_PATH/jgit"
>  		chmod a+x "$CUSTOM_PATH/jgit"
>  		echo "$(tput setaf 6)JGit Version$(tput sgr0)"
>
> base-commit: 266e43f1f7d2a0bae6eff610dc2ea8c572cb321e
