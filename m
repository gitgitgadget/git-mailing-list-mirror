Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.145
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795975165;
	b=dFUP3hmvZ5NhJmkhIoU/X9eogKklgtl/qIvgzolkiBoxv7dNL64zQeG4wpNhphSX9t84
	 UUJgnYZik67W2BH4TX2UJV4z5aeMfoh3Ry2TkhcKPwaybrf8D7vqHrAvho6ZtDVOnGJKM
	 EW/SAVuNrBoE+1erciLU/zspkU3mFCY9vAy2EumZpeYjgleYip18xEYnF4CI27riMi8Rw
	 ZKqWB9en01encE6TdPktEHhP4QEof5FiAyfTB4x0RQrfGzHwmLV4+/lkIHjXCrGlb6pyf
	 R2ioCCB+y4WEJIpw4kK0DSdR5ofFJQ42ywPwQnSMxW/98+lJ7YoPemhQ0crzmIQCsvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795975165;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=V99G1N+aSgzr50Oda326w95pxrspkRVfrqLPnNHAstM=;
	b=1NW/HM1jx7Cq+KN5BNQ01nUk4AAmVyviyigqPMJJmLz6vzWfXl0MspUfHl1u2RRFOYc0
	 LLpr0uVP0AThBc2arqA4uRntI1uGnqAmi3wzDEC8OcP7M2m8kyf9v3RMiQtMnv07zOFn4
	 YeCwSZTWkcLzgyzbE/wHPuw5V5b/TibWklwKrx1zx1UtkNLjzWYCvRZN9CyliD7wPHRhC
	 uzAs2TmpK0mcCnBq2xmbHvZUDvEKM/WhVbdM+OJDNmaPZDNZf3oZ22scbEksMZgj58Xk9
	 05J82FOIJU/Q7PEQhQnHi1sV8z77GJHKSsfzvXUme7JEnU4gw1/U0zlOQICHQfQJPCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm2 header.b=lhoE0OfI;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=oYvrTRvG;
	arc=none smtp.remote-ip=103.168.172.145
Received: from fout-a2-smtp.messagingengine.com (fout-a2-smtp.messagingengine.com [103.168.172.145])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5A47606A6A1
	for <git@vger.kernel.org>; Sun, 29 Nov 2026 17:59:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5A47606A6A1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm2 header.b=lhoE0OfI;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=oYvrTRvG
Received: from phl-compute-01.internal (phl-compute-01.internal [10.202.2.41])
	by mailfout.phl.internal (Postfix) with ESMTP id D7F64EC1442
	for <git@vger.kernel.org>; Sun, 29 Nov 2026 12:59:12 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-01.internal (MEProxy); Sun, 29 Nov 2026 12:59:12 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm2; t=1795975152; x=1796061552; bh=V99G1N+aSg
	zr50Oda326w95pxrspkRVfrqLPnNHAstM=; b=lhoE0OfIeR2JFe6ZKFGm4bBUHl
	Oq03/TnYJGUFP55QIm0Ua3JiyCx5g2RCOPYImO76/01KGthyWzPbIOBKbx14w8aC
	50pMXWe11PgX0/VvUKTWixAw/F3IG8QyrP2URcBtt8PYkGSsgtKU16ooxYO+fa4C
	x46YQNGe3wKR3oIUBDvkujN6Gr0vEKrn6OXdFk2mx+0rmuTTYjctTJLsK0IV7q+0
	jv4GolhZXEoVAAcX2F4LTQHnVKVBCbI3VLHnK/2EXQ/E/dgIppGuR35cxAQoqO9p
	5JYO9S5Vn9pJ8nXJqLmDag6t3lPmRh5Qurijzlp+MiFGGeNKQEi7HR7/UVNQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm3; t=
	1795975152; x=1796061552; bh=V99G1N+aSgzr50Oda326w95pxrspkRVfrqL
	PnNHAstM=; b=oYvrTRvG6COnkCXexXGop6nXpRkzkGOlM8wgDcxRSUiforCfIRE
	PTGJ8FEl5oQI//AujzbqyCgLRzFrdtNCwscfSYSwa731hjCp/EYJnTLTzM2Ab96s
	D3SHKCPJ7vm93XijtunMdIolZSgGPp/WcHLgFIltG+1K7DGA1/DB3NQCKN+c47dq
	A35dZ9QkFMkvDJBzKKWrBR9s7fsGqHMYVmSiSMMLd/cT2gIu93Wao9Y5MbfQuWLT
	1pkdaX0jrIrjVfK9NP8S/HepQt7P0r7/fw+PXa/sRixxJ3kzSxiJAQnd/s1+2y8j
	JbjWEhJ1v6VBS6OqAR3/4BevohD/VlrJQkw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1795975152; d=pobox.com;
	mf=PHRtekBwb2JveC5jb20+; rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm2:rsa-sha256:L9OLDAPZvL28B/rkZCFlf8pNGuQFf3KmduasKFuT+1phl5s
	juYGJk/OIrWDYAa3EchjsVRDi1fUA4fHLdGmN6n3G9kFg2nNjthHyj776qcovcOR
	JeLEN5daLS/6XwCQNIHU6vhoHeAvc9sjjRmWJIrkQbcx5h10DSgPci36Roh0pSm3
	npCF0hsrMpwkDK5J/4EL4UVGiAV9ixemV5LfC8HAvUQoGyrkyno+efJdiSla4lGS
	tuIHsgER39toflhlfj5NTziYIRKjmjzaaXEPiQI9Ow7KfnD/MXjYdk5UEB+culfN
	QuRdpnEGuRO+lEB07PUaDMWK+7gJiAYiCC67gUQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-disposition,content-type,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:Quft/NM17C7lgYgapdeQ+nywGP30Rrnm+UDI+AHhAog=:AFrEastaJIWgSdXakUVrjulubF8nj1gEvRiOXMXAMgU=;
X-ME-Sender: <xms:8GcMa0nMgQ5w_WBsap4dAHVA2A0nh9TGgrkNkDot8pYQTXdBPIS4XA>
    <xme:8GcMa7SI6x2acKakCce7kYsqOxYfhhkgQ-I0ZzDuyrZykW4_qR610-5XFuM3muQH2
    lwuFqgNKR-2i96hm1OaR1D34dmHFga6BvRAprDuMd8vYiY2F4hLrkI>
X-ME-Received: <xmr:8GcMawD1iKwOuDdbefYE-AENohpfKG6jEHc2ku4fcIfP29Agpk1M7DHD8hdR6MoVJS_8D0h74rzG24UuhBOa-H5d27gQ8dfIAW_zD4nClEGgwruzND4AXzE>
X-ME-Proxy-Cause: dmFkZTGRwAAAQjSyRSSIqQRcjuBl6h6hL90W9KfM7fHaAHhxUjmCO78IjIPrX5eSArAqR3
    L8ZTAo4ZJi1s67KmjbZc+gqN2cyJxrFoOK37a/lg+893NbwTA0pa4Cpqq7/GXXB1MwT0w5
    o8uYdvdWzaSdUaeGkXMbYe5xaYk1Qi/u1uqxy/YsWyeHp+rlWqCF9Vh7FcVGBQ7kaxVPcD
    8ZXkjNLbpDDA9Js1tPj3OSKRVMK4nXxeIlGmXzy/QxfqgRmYF1caJ0XeK0jAeLRJy5sa8q
    A0+G9ELOwzMKeHN05+2yI+BDt0zkiW5u5rCRyIJkwerpoRCQGdLqgfMjaRlEGSR7fsY1gH
    E2oQ+heCsEil6bSw4t2If6p4m51BLu0slrlc3Uv3tH//pecCgcZQWe4ouHeS+m5kfL0pOa
    gc/6jjLqhUT+IYavfUDP6yw10JV+847BuzCPB9n/CEVYTWOsfDlHJD5nfWP6clAdLwtGN/
    /6/VIawAgG+BUBPnab6Z9w9Kp3ohHVHDVR6k/kQeV/BY4GFk7Xs1wFMWKoAxVVs0PtAstG
    aNvJBGoJP8nczQCMT0EIv6HIZnm9Yh0JqO/rpfHYTf0dSqqBMpTzn7kVwci6/ZwwtTdDFy
    o6iKTFWxa6vLhOD2wbOyRggd6spO8XT0Jeqcgwq4GDQ25/tJ37b24eYlWiZg
X-ME-Proxy: <xmx:8GcMa6TUOEfPR2kyU6K1FNOdZNsnQyBko92Mmyz0biVZFfSYgmWG3Q>
    <xmx:8GcMa2pdzwsdkcU57UXkQBA6cr-kCgKSTSxhG56Ifj_voBMWWfXktg>
    <xmx:8GcMa0yDgWlMo6UgDHwMPXiXcd-Fdlr566P6c8jH76r45S1v8DM08w>
    <xmx:8GcMazI5_qfTT37g3mTdc-EVzSonpE-UUT3jpf2HgqUPLoDQNZX6SQ>
    <xmx:8GcMa_SbY1XH3-Cotm7GT8nHnjWRgMRcCMZZB99K6m-jyFf0lnmFwyr0>
Feedback-ID: ia13843cf:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Sun,
 29 Nov 2026 12:59:12 -0500 (EST)
Date: Sun, 29 Nov 2026 12:59:10 -0500
From: Todd Zullinger <tmz@pobox.com>
To: Alessio Attilio via GitGitGadget <gitgitgadget@gmail.com>
Cc: git@vger.kernel.org, Alessio Attilio <attilio.alessio@protonmail.com>
Subject: Re: [PATCH] ci: use sudo when replacing dirname
Message-ID: <20261129175910.bCTHswdq@teonanacatl.net>
References: <pull.2335.git.1795974509492.gitgitgadget@gmail.com>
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
In-Reply-To: <pull.2335.git.1795974509492.gitgitgadget@gmail.com>

Alessio Attilio via GitGitGadget wrote:
> From: Alessio Attilio <attilio.alessio@protonmail.com>
> 
> Ubuntu 26.04 already provides /usr/bin/dirname. The dependency
> installer replaces it with gnudirname to work around a bug in
> uutils, but needs elevated privileges to replace the existing file.
> 
> Signed-off-by: Alessio Attilio <attilio.alessio@protonmail.com>
> ---
>     ci: use sudo when replacing dirname
> 
> Published-As: https://github.com/gitgitgadget/git/releases/tag/pr-2335%2Fkairosci%2Fattilio%2Fci-dirname-fix-v1
> Fetch-It-Via: git fetch https://github.com/gitgitgadget/git pr-2335/kairosci/attilio/ci-dirname-fix-v1
> Pull-Request: https://github.com/gitgitgadget/git/pull/2335
> 
>  ci/install-dependencies.sh | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/ci/install-dependencies.sh b/ci/install-dependencies.sh
> index 10c3530d1a..fc506c436d 100755
> --- a/ci/install-dependencies.sh
> +++ b/ci/install-dependencies.sh
> @@ -84,7 +84,7 @@ ubuntu-*|i386/ubuntu-*|debian-*)
>  	# See <https://github.com/uutils/coreutils/issues/10508>.
>  	if test -x /usr/bin/gnudirname
>  	then
> -		ln -sfT /usr/bin/gnudirname /usr/bin/dirname
> +		sudo ln -sfT /usr/bin/gnudirname /usr/bin/dirname
>  	fi
>  
>  	case "$distro" in
> 
> base-commit: 1630431f326e15fcde608827b5ff38422528eb59

Wasn't this already done at the beginning of the month in
c9d34aed3f (install-dependencies: work around a permission
problem, 2026-11-01)?

-- 
Todd
