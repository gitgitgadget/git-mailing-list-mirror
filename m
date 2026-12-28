Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.17.20
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798467454;
	b=hUJJqJvVxRcC5Wolyrb7cKrvR8/g760XVZTiHYxixzHnF8aUlzRVi1sQIUiiwDKZ1WNm
	 jtiweSgJMg+gXDJA3yo0JiIDDQZSsxKZxf0zeaYLlSecZVZmAVXVFK+pl1XDSin1LBpgQ
	 1/Xk4Qob22S1TgF6TBDa0GYE+DOwcEIFii/BqBpPi0Z6YF0UbZiv28fFtrKDMNqO4hymD
	 FO990MD7zhMv0k/CwXf2JLy2FvYEcr5xlJYsamYip1TaI2uGIS3u95147KVXBv3p+g96g
	 +4SjO+RWqia5Gt4ecoB3XRHYlzAGLwuwSD8sA0RKRZrePw8ifW9Tev2qe2HewlZZtwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798467454;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Provags-ID:X-Spam-Flag:UI-OutboundReport:
	 Content-Transfer-Encoding;
	bh=q7oU80U02W970JDro3eUnaRZOappJbIJMfZ836atNpI=;
	b=hLZ2DT+wzG+07E/ujdACGGBwgc6NO3CGxOQYAvI+rhtzImWY0BgrXiofX4DIxvmCGGRa
	 VVvQJ5llA9hwGlsj6nmC/Zmb4mjKSAKZihEXv+e2t7mjl7LP5Jpx7Qv/ppJ6ojuE5iuxz
	 vSSHe3nfoYsk0icPNImBu0bKU70PuLgOIjJLP6+EvUn6W/L1M18jzGwBBCnpeTOSOZhBw
	 bCY6SFzyGyiEgZY0UANAHCG1L2aem6XTWXYZvTcaqvQUWq3MohHFtJ2pjEY3nftJidXGi
	 SkX4cGcl/kcZIK/dx0B/P1c4mK72WNwhktukRn/xR1N16zgwr5m9NgVMbxEziJ+0E0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmx.de;
	spf=pass smtp.mailfrom=gmx.de;
	dkim=pass header.d=gmx.de header.i=oswald.buddenhagen@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=ieL4o2kR;
	arc=none smtp.remote-ip=212.227.17.20
Received: from mout.gmx.net (mout.gmx.net [212.227.17.20])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F2E6606A31F
	for <git@vger.kernel.org>; Mon, 28 Dec 2026 14:17:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F2E6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmx.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.de header.i=oswald.buddenhagen@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=ieL4o2kR
DKIM2-Signature:  i=1; m=1; t=1798467451;
 mf=PG9zd2FsZC5idWRkZW5oYWdlbkBnbXguZGU+;
 rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
 d=gmx.de;
 s=s31663417:rsa-sha256:t2QKTEYpGKqYMj52laAOps/UBQhl
   WM5URwlRFaybSD6rIufEcefP+bGRsERNww+vzUiD85IUlZf5cYrsNIpx68KZhaypk6ufbSn+I/z
   EnFKICLFro35VP7/0ZyJ1m82o+9xOHpE+R03Z9RaiNKiHRPTuJ189MIHuZggWw3taWu5J/GtiSq
   pj8PCChI3ZYETWIVYdcI7U9oyM8YII9YJ5xAaNAT4GLEHWWYxl19SUjDsO1uvaqYTEG3Cdd9jxJ
   ZWBB4aevV3ZijJ6xdKCknA0YiKGs2WVlnvnpV6mblqupFcx/L7Ln4u2pDphxGY3WFDdQeJvU3Yp
   p/vJ0HeafEmvdA==;
Message-Instance:  m=1;
 h=sha256:
   V8voW9n+X/dxA7szC8w2jbhkaZGJqV9Jp18KX+bVtx8=:
   q7oU80U02W970JDro3eUnaRZOappJbIJMfZ836atNpI=,
  sha512:
   7D+DkeBkauXK2duvLdzfBfAXEUYMIBL1O7gqgfVhE9tnxBc396e2w9UgbNU6YbwJBrPt/NBoaj9VZW6WgTIfNA==:
   27YSUMC2Odjy8HknRcXPG9nF28ejmOJ8ZDABjcXrDQIgZ2jF8u56zgaPzCVwN+pQmyRNetAZALr4AiF2PBRNTg==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.de;
	s=s31663417; t=1798467451; x=1799072251;
	i=oswald.buddenhagen@gmx.de;
	bh=q7oU80U02W970JDro3eUnaRZOappJbIJMfZ836atNpI=;
	h=X-UI-Sender-Class:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:In-Reply-To:Content-Transfer-Encoding:
	 cc:content-transfer-encoding:content-type:date:from:message-id:
	 mime-version:reply-to:subject:to;
	b=ieL4o2kRnrqja/mNVvmtgELFbTiste9TxDsPZUqUes6nXEEfmfuJwtjzRME2UMjq
	 MZSbXEW04JtGNm/fqSn/2Ffj5OKEiwg81BhM9O8BWnywWOKvL3Mj7ObjO6tRtxqgu
	 Wgtl/C3dcwYtL0HW5Ky7zX4eMbY5vQQOvjovEMwxjdgLey6XvN+vHeOi+iCWxitTD
	 JscSKBsVRCoOKkh5gxMlpwe68UVDHC+KKuzsceelYcOdcNJ6nKTtmEs/L0cbl4xSG
	 L5ieWXyoNdrLrbrq08rKZHghcs9rtcUVeg3xg77HO/4z3kpvm0FPH/1byF5V4SZ85
	 OWhaWcDcHXSxnGw/ZA==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx104
 [212.227.17.168]) with ESMTPSA (Nemesis) id 1MIMbU-1xW42p02HE-005Lhk; Mon, 28
 Dec 2026 15:17:31 +0100
Received: by ugly.fritz.box (MasqMail 1.0.0, from userid 1000)
	id 1xiBXW-hKi-00; Mon, 28 Dec 2026 15:17:30 +0100
Date: Mon, 28 Dec 2026 15:17:30 +0100
From: Oswald Buddenhagen <oswald.buddenhagen@gmx.de>
To: Alejandro Colomar <alx+git@kernel.org>
Cc: git@vger.kernel.org
Subject: Re: [bug] git-blame(1) shows author date instead of commit date
Message-ID: <azJvehatLCvkmvZ4@ugly.lan>
References: <azJknePGPM0Bpn3s@devuan>
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Disposition: inline
In-Reply-To: <azJknePGPM0Bpn3s@devuan>
X-Provags-ID: V03:K1:Ae18otyX/ZkpggJJoufvbTfD+mP/B0llN4095QEwndr22/Q2ntG
 6h22YRqdCbqe4HpKOvo23FBLFTEjHGyjo1A58zVwAizO3NQTgX8CvQ/mZUCh3r6Hw1HXL90
 dEt8ySDlZOEpcl+F/QnouAQQG05Du+UtIcSorftPmFY5z98TX15I4/zJnBA3nMpy1Ha40qS
 S2ohjrh96ZZv5ETPmdA9Q==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:NkRC3lvnMAI=;L5hZd45y/gzUv/N9stxSij4zR8L
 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
 rCy0QoYhgrwZoFdmtwzFELkuUrsQQyI0w
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 28, 2026 at 02:46:38PM +0100, Alejandro Colomar wrote:
>git-blame(1) should be showing the commit date, as that's the relevant
>date when walking the chain of commits.
>
i would generalize that, and therefore link back to=20
https://lore.kernel.org/all/CAP9es6tyaGwfTguz5zgBmE5xN7MLDN3-rxRfo_JJBf79R=
CNzgg@mail.gmail.com/T/#u=20
(yes, again).
