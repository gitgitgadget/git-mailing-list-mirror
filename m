Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=23.83.218.253
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797914008;
	b=mYB+60wkoQBAi44lWEX31hqm+1EE2rurVHWzT/jo19PzcrVRBrpIaTm8UZvj1hAblYb/
	 d3NTohRVvlcvCpuuRS/FAAuHdXNDnU0t0pagc8CrfLuQzi7G7Gqt84+iyd5GEz7DelSw8
	 30yoAGQ4+EDYbVnEWPfKXFaw5Ae7wM8panNMmmMoLPxODS8cLLCKk9UfKO8l2qXQhZ0q3
	 GmAOD5EvwPNFEquPUhEQmsFLNsFpqefxlwFi4oMYDfp0XloUsZoZ4aBkYjvJGwCCdrYEL
	 e05LwohUG5k7f5OPRC4Mmyu0l2E9kBZ1sWZLxLX0G1MSx/TSIkLOV54XsML1axBhFCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797914008;
	h=DMARC-Filter:X-Sender-Id:Received:Received:X-Sender-Id:X-MC-Relay:
	 X-MailChannels-SenderId:X-MailChannels-Auth-Id:X-Battle-Ruddy:
	 X-MC-Loop-Signature:X-MC-Ingress-Time:Received:X-Hostinger-Mail-Ref:
	 X-Hostinger-Mail-Id:Received:DKIM-Signature:X-AuthUser:X-CM-Analysis:
	 X-CM-Envelope:Received:From:To:Reply-To:Subject:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=cBu1Pogwvyg3UNSYP6pEorNfgWaHcleopGvXA3UnRb4=;
	b=Zn52ztBSaxXhGMoEcxSdveYxhv7/W44m4KuFqiOBHUKQge2x0ZP8/B0vTZYSWDpU8DkQ
	 0C6qGR/FLnB9f2RiQWQVukqLLYAGOUohL04BAF0Ld9jwwY9AWg6ZAzxdrKN6ZSvFHayXb
	 QfJrlu2aLQjh56dLYGvmeDz5kdhzgszbWX1ZKopkvusftqDxpdOu5Qwh0JkDijDgF/i9o
	 FOnQTiVM7zdjE7l5kA9UQADOcvQZl52KPTbDawozxpUfNBXntJumOklGzueWoJhFjddOO
	 2+r8gHa4n0vjnWbp6sB5Ir3iQLUiVB1SmS7L2gfrdMJNJYjhhh4JuIqjPMvG4mIYrSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=livelyup.in;
	spf=pass smtp.mailfrom=livelyup.in;
	dkim=pass header.d=livelyup.in header.i=@livelyup.in header.a=rsa-sha256 header.s=hostingermail-a header.b=j697RQ54;
	arc=none smtp.remote-ip=23.83.218.253
Received: from iguana.tulip.relay.mailchannels.net (iguana.tulip.relay.mailchannels.net [23.83.218.253])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEF37606A31A
	for <git@vger.kernel.org>; Tue, 22 Dec 2026 04:33:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AEF37606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=livelyup.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=livelyup.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=livelyup.in header.i=@livelyup.in header.a=rsa-sha256 header.s=hostingermail-a header.b=j697RQ54
X-Sender-Id: hostingeremail|x-authuser|keyur.o@livelyup.in
Received: from relay.mailchannels.net (localhost [127.0.0.1])
	by relay.mailchannels.net (Postfix) with ESMTP id ED0E363637
	for <git@vger.kernel.org>; Tue, 22 Dec 2026 04:33:20 +0000 (UTC)
Received: from fir1.relay.mail.hostinger.com (trex-green-2.trex.outbound.svc.cluster.local [100.102.0.175])
	(Authenticated sender: hostingeremail)
	by relay.mailchannels.net (Postfix) with ESMTPA id 7B50C62D59
	for <git@vger.kernel.org>; Tue, 22 Dec 2026 04:33:20 +0000 (UTC)
X-Sender-Id: hostingeremail|x-authuser|keyur.o@livelyup.in
X-MC-Relay: Neutral
X-MailChannels-SenderId: hostingeremail|x-authuser|keyur.o@livelyup.in
X-MailChannels-Auth-Id: hostingeremail
X-Battle-Ruddy: 5f087a550003d657_1797914000878_4143232934
X-MC-Loop-Signature: 1797914000878:130434516
X-MC-Ingress-Time: 1797914000878
Received: from fir1.relay.mail.hostinger.com (fir1.relay.mail.hostinger.com
 [148.222.54.65])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384)
	by 100.102.0.175 (trex/8.0.2);
	Tue, 22 Dec 2026 04:33:20 +0000
X-Hostinger-Mail-Ref: eyJfQF8iOiJcXF8vIiwicmVjaXBpZW50IjoiZ2l0QHZnZXIua2VybmVsLm9yZyIsInRlbmFudCI
	6ImtleXVyLm89bGl2ZWx5dXAuaW4iLCJ4X2N1c3RvbWVyIjoia2V5dXIub0BsaXZlbHl1cC5pbi
	J9
X-Hostinger-Mail-Id: d096b6e6fdc011f1a419bc2411a949a1
Received: from smtp.hostinger.com (204.12.233.75)
  by smtp.hostinger.com (KumoMTA 172.65.255.143) 
  with ESMTPSA (TLSv1_3:TLS13_AES_256_GCM_SHA384)  id d096b6e6fdc011f1a419bc2411a949a1 for <git@vger.kernel.org>;
  Tue, 22 Dec 2026 04:33:20 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=livelyup.in;
	s=hostingermail-a; t=1797913999;
	h=from:from:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:mime-version:mime-version:
	 content-type:content-type:  content-transfer-encoding:content-transfer-encoding;
	bh=cBu1Pogwvyg3UNSYP6pEorNfgWaHcleopGvXA3UnRb4=;
	b=j697RQ54PdR95RgzB8uTJKGC2zw68pE+RHakIivIOxKYEOkiIKeGaqOjTB/nfmNhRGu+sj
	jxXnKjrFeX6TYViShjrvpjVD0bXA7oe3PSZ7bJX7wF8TONR5yjfP2/LoYNlZa786Ikn741
	ktLIEF+3hV+5M4k/rDnwNHtqTrJK2X9Lr3/X3+nqC64j2n6Lz4hCi/Swe4XdVAojoS53J6
	secjltgimmsZ8lLFyixMh9s0R10BXVTODMJ6xIeG8NtbplWin8L5jzuei8HRgqVhy93Zc/
	c4vaQAQfcPdV5f0cVB237IXDJFvP/GQZXZpcyUUFofwt3kKJPo+mFA6ER/m+KQ==
X-AuthUser: keyur.o@livelyup.in
X-CM-Analysis: v=2.4 cv=fOFr3oae c=1 sm=1 tr=0 ts=6b29fd8f a=APhLzZuJtMP1dYhX52VkMA==:117 a=APhLzZuJtMP1dYhX52VkMA==:17 a=IkcTkHD0fZMA:10 a=MKtGQD3n3ToA:10 a=pUM-KoujPXoA:10 a=5KLPUuaC_9wA:10 a=DpjJA5l1AAAA:8 a=kvHeEvXfHGz8Dwm7SXwA:9 a=QEXdDO2ut3YA:10 a=-FEs8UIgK8oA:10 a=zgiPjhLxNE0A:10 a=zZCYzV9kfG8A:10 a=rWLbjwoLXuaI099YF5Lb:22 a=n-hvJ0OyGzmesy0j4uMe:22 a=NWVoK91CQySWRX1oVYDe:22
X-CM-Envelope: MS4xfCB/rJrFT4Mv4BquJQxJ/vkyYi1LHhobhn4q21EWiN0mqEA0Vg83NvazEHZeflk/a71PNcdkNX5hu71wWguD+9uU/aq7C32o9OMvlGkxJi8V1tvslZYb gHxRXf/Xt8JNxb4DTF61p36tl33Rm1x6qWjSCZOYYc5/bh+7Q0uowr7ZLSEDe1THKicKqfvuMIJ8UQ==
Received: from [192.168.122.8] ([204.12.233.75])
	by smtp.hostinger.com with ESMTPSA
	id MLE1NND8KWuL9iUAjZL6QA:T82
	(envelope-from <keyur.o@livelyup.in>)
	for <git@vger.kernel.org>; Tue, 22 Dec 2026 04:33:19 +0000
From: "Keyur Oza | femina.social" <keyur.o@livelyup.in>
To: git@vger.kernel.org
Reply-To: keyur.o@livelyup.in
Subject: A calmer editorial home for Gitforwindows + FREE Verification Badge
 (till 31st Dec) =?utf-8?b?4oCU?= femina.social
Date: Tue, 22 Dec 2026 10:03:19 +0530
Message-ID: <179791399942.13388.12909389190206339562@livelyup.in>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi Gitforwindows team,

I checked out Gitforwindows ("Git for Windows") and wanted to send a personal=
 note.

Social feeds today bury genuine stories and links under ads and noisy algorit=
hms. We built femina.social as a calm, high-signal micro-blogging platform fo=
r concise 144-character Briefs with direct article/story links, Rebriefs, tre=
nding topics, and a built-in Brief translation system so audiences worldwide =
can read your updates effortlessly.

As a special launch offer (valid till 31st Dec), we are giving a FREE verific=
ation badge to our first 100,000 users=E2=80=94simply create your account at =
https://femina.social to claim yours, and your profile will receive the free =
verification badge within 5-6 days.

Create your free profile and claim @gitforwindows before 31st Dec:
https://femina.social

Best,
Keyur Oza
femina.social
https://femina.social | keyur.o@livelyup.in
