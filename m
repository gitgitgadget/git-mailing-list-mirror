Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.144
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797609685;
	b=38aYZU/SwB/R0MwKg5n0W0uLZZzSnQg/eGRqzt4azRS48JphI4UM212ni6n0L05AQ0/c
	 dCseE/Eg7GG7MBU9Mgy3h2svxh8yq7DhAJhNrzUhskcjfmj/V+OEX7Imc29qN1Dkir1ye
	 yTWPkZAGwFMCsHsycgsp7VB10X00UVFPOlWbmg0Jgscktep+0FrEXlME2rzOgzsKWaHbv
	 4Jph0jG+EazvetPX0AMMCglobWg7nkFGPYYk9Vj7f0TlY34lLFuft6Z7z3yWLG0k2ppqd
	 PxR4+X7PtLEHcYmDr1XVPbm4KxfJ1X9PjcihWWGa+RTxqd7X2u7Wy+S8K3+uX2qTNqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797609685;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=IUVeyCKy/5h1xd+ZuDNHD5An8SUR8GUWNhxneINgpDs=;
	b=Rkhl073i4PNW3u09Jr+6N0eE7d0ZzNNSVXO5JvOHS+Mge4moHqMP0VN0t9yNvg2m2hzt
	 VGIhmdt4y/tJZS8eE1gJcQ+iiRlrUyDyWxSdNpZijD1PYLKVZxqbRlD2LOwDTqV8Anz8I
	 HLAfabfEFXiorJ1wJ5hFC7kVxoslk2W8RiqjFh5vvKGjEf1pthFMU/XzfyW7Sg80TiVtT
	 dOnbyYBUipohwRlU59XJRqVQHOFcWZAyjiv0i2osx7ov/StkxDVTlwh6n2bkJpNwK/AJF
	 MZPjjQxPhOttftREdW9L6WReGqqZg7E/KVTWyF9T4ThcmY1HyGJlGHgkiKSOoiMz7hw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=daniellockyer.com;
	spf=pass smtp.mailfrom=daniellockyer.com;
	dkim=pass header.d=daniellockyer.com header.i=@daniellockyer.com header.a=rsa-sha256 header.s=fm1 header.b=VvW7gd2F;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=zSbyS1jC;
	arc=none smtp.remote-ip=103.168.172.144
Received: from fout-a1-smtp.messagingengine.com (fout-a1-smtp.messagingengine.com [103.168.172.144])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32C22606A32E
	for <git@vger.kernel.org>; Fri, 18 Dec 2026 16:01:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32C22606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=daniellockyer.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=daniellockyer.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=daniellockyer.com header.i=@daniellockyer.com header.a=rsa-sha256 header.s=fm1 header.b=VvW7gd2F;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=zSbyS1jC
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailfout.phl.internal (Postfix) with ESMTP id 3336EEC01A4
	for <git@vger.kernel.org>; Fri, 18 Dec 2026 11:01:24 -0500 (EST)
Received: from ams-imap-13 ([10.64.2.33])
  by ams-compute-02.internal (MEProxy); Fri, 18 Dec 2026 11:01:24 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	daniellockyer.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm1; t=1797609682; x=1797696082; bh=IUVeyCKy/5
	h1xd+ZuDNHD5An8SUR8GUWNhxneINgpDs=; b=VvW7gd2FST/VTgfXBrAZhh5P5W
	2ipwmlnXFdM9D3dxF0RlHAE7NVibPjIG7DP0BQN318cOVOgnaLn+VRoGbxJz0XrA
	ffs4OyvvVXUMi79Mewem0WncnWWlyNuJazwTXtINHb6LZmm73zJ1T7ziW2EHqCML
	Uc7vZIrOTU9Foby4G45QEKA+i7hqeNA997BrOWuATvNwkVECxCRNQUqb/hhektgx
	H07h5+lWfo6h6ji1PE77RIMkAZSu3NYnmgrYiG7sw6i6gQkubgJgZXTsCL8ol/Xs
	giq4yoP0eOXnaBQKac92AzivSleCbKIDOQDFC81BDUz7WR+mCq+/g+pmsa7g==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797609682; x=
	1797696082; bh=IUVeyCKy/5h1xd+ZuDNHD5An8SUR8GUWNhxneINgpDs=; b=z
	SbyS1jCiaN05qiLFqiKTw+sLDb1NYDYIY61qtAaLEx3MLk70eVhfySRmzJvth/4K
	4z9h0oanV1ynvMxu93ArTG3MrdbJJKveeQ1nw37g/4xaywsFXrZRTzkX1fypDGJ3
	NebVAE3ZPAFF0fUKNGi+Yv7IOploIy6Xq515mUc7DSu0DMmjV4V+qFAAzZ3NFy0o
	+ExRZd7/iO7D4wkOG//8L7q/OKbVqrCPnphjTxM/03txyfoDGscD+rt94ncpDbMF
	tHPR7RdwSpQULISitS1R7covThglyYBGEHQ5XI+gxomob0kVuGbwEhPsHsCNm3yx
	ZY7G2NtyfESpNQRnWZCeg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=daniellockyer.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797609682; d=daniellockyer.com;
	mf=PGhpQGRhbmllbGxvY2t5ZXIuY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:BfymDPjyeRGp3tWODn9WVd1ZKn8Gn1pXTLSR3DkTbZAGV3l
	G2NRo1MHn51XVQTj+6/ZDIh2oip2+NmyeFOWkzmhlu5CTWN5Ed3WZyHqProNtOh4
	RLnnfFLlqigO1saO1+h+cC8YInipiGhUdQJGA1pZI6w/vAVDFbvlglOTOXmZLwjx
	8B1DDkG1hYFzG55S+fDlv1Sh3kRiDYbVx4pfdpQmq9b6x/EPGcZJFlZixQBzQN8h
	yD0LRLYeU8P5mwgVDs3nTeZbRycHi3d/JG/VMDulVzk6s5Wm2WVMguQFCQFfcxMC
	YKqUiFbUObpCORQVbpYWeGnneYjwY7bXBkAe9XA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:EB/QpW5SRPgIaBgMK8kk5VAgkHHXiw3PDZinL+rcERI=:IUVeyCKy/5h1xd+ZuDNHD5An8SUR8GUWNhxneINgpDs=;
X-ME-Sender: <xms:0Fgla10h7uH2i46-dSgUSCZtWlk7eRkEmTPhT2m54P7VYtyHBWCyMA>
    <xme:0Fgla26WqGcUDwOTt5Tr5J-qGdv85j0Ky82MoLTjRIM8zs7MXH7CGgvVCWuS3aYnU
    gmL5FpfFp4YP1V6REdnvTuY0e9UM-CJGFb2MSjMwhjmvc6tvLzzTQ>
X-ME-Proxy-Cause: dmFkZTEPPhY2zaq7cRqc11VsQHGH9IgcArJC/Mv7OKfmtu75U/yWzJeH1SnuvTv+n/LfCd
    uA+3ntPux9HtgLGuV3hefAdqStWlRGwwR8E7PCgN5uWJvsY83PCK7+O8iLRz2qyFy/scMr
    SyKY/MMztbuahMXC1uu1VMMbNOopXz39QV8l5zzjNJ32qbCNzxGtBitaF2TYIqqoI9LOnp
    eGgaZOR3nx6VamjCBNjdDDRsF0IJLKCY563LUVdDAC8FOR53OAgRwzACA7mvxg0BDe1bjy
    V17paBxVSdh47dun3HE6kWeXP8WG7/7O7aGmCWANfmpR5y6i79gPCTSFvHN7Se0bVGD7cT
    HRqSgiY+rN+hBAl0IieIYxx5nyILvaTA4VniLGQjoIlINEYpApKxxGCdF7al2n+uVKKBhq
    nQx66+Fa7s2095dErn95RaMsQ+ivqcMAPJvgXXRxZtoLVU0uKHdUicbRMrBh7YzfzBF7Rk
    xG8aljBAJbonaLaEYvw1n8B0iUT/kgdQVpwcNUJ3wvEgdXEeO16YaRr2YXpLPW/szXMLpJ
    S2NpJxfy6YUaOgeiyjzNAuK89Qd04TPDAwc7RkeLqyBM6Vm3Rg+HSNd693SAI8sm7VqZcU
    fEU3VZ9HwfIs1qH0F46xoHx4/40weHAh0J4yPwUOAOnCD4fM0u5xOvZAU4YA
X-ME-Proxy: <xmx:0VglawwTVNWqLj5213e0lxcyEtuUL7e0Qgym6sz-TGlVaabce10cVg>
    <xmx:0Vgla8Bnwz3SNyjkOwYB2Grzd3K6P1k7q8KgfN691VpL3FuZnj4MvA>
    <xmx:0Vgla1Yoy2pvj7PObfPy_RhRRbsP_yxWVVmopRIk-AiuVbOx6FrRig>
    <xmx:0Vgla8jxlsyn9E8b_5_63saiJmF48q--vR1ltL-oDciYYaHhxC33og>
    <xmx:0lgla7CdJHAuMqg73kiWi6bx3DMeoRRBUWAVUGlDQSlkWrJ_4gurS-Q6>
Feedback-ID: ifdd14462:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id 22308F800A1; Fri, 18 Dec 2026 11:01:20 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ThreadId: AjcqSZS6F2bJ
Date: Fri, 18 Dec 2026 17:00:59 +0100
From: "Daniel Lockyer" <hi@daniellockyer.com>
To: "Patrick Steinhardt" <ps@pks.im>,
 "Daniel Lockyer via GitGitGadget" <gitgitgadget@gmail.com>
Cc: git@vger.kernel.org
Message-Id: <4603973e-3003-4bc8-a7b6-678c400f843d@slotai13m14>
In-Reply-To: <ayTcYcC97p2pGICe@pks.im>
References: <pull.2367.git.1797326987.gitgitgadget@gmail.com>
 <pull.2367.v2.git.1797535751600.gitgitgadget@gmail.com>
 <ayTcYcC97p2pGICe@pks.im>
Subject: Re: [PATCH v2] diff-delta: extend candidate matches 16 bytes at a time
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

On Fri, 18 Dec 2026 at 07:10, Patrick Steinhardt <ps@pks.im> wrote:
> Nit: We typically start a commit message by explaining the context of
> the change first. It would certainly help the reader to write a short
> paragraph (two or three sentences) what the function and loop are even
> doing, followed by the observation that the loop is very hot and thus a
> good candidate for microoptimizations.

Ok yep, thanks for the note! Will fix this moving forwards

> "Suggested-by" is a bit strong as you're the one who has suggested the
> optimization, I don't think I deserve the credit for that. "Helped-by"
> would probably be more fitting.

Updated!

> Micronit: while at it, we could also add a blank line after the variable
> declarations to make this at least a tiny bit less dense.

Done!

I'll send v3 shortly.

Thanks,
Daniel
