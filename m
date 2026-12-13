Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.15.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797175513;
	b=nJzqlj7N9IEkue6ap7HZqNLg1sxRklEUXj9OThpCkjKnMyyb41y/lfKT3uj2B3N1ScAb
	 8CXU9WyzBlazmYzgJDmADOthknofRKIS6IJkwVBMJCszDMfSIu8JG9aYI4ZsdxWpcey/p
	 8oiUZeKmOZQ7PERQeDqDvBFSxu5Ke44Od8QlMtVIZ0jXRi05eW+0QAvYGHusQ40CzmXVu
	 kYCpYR3xQbvQsCTDA5bgpKrKXoUVxfQWoLjSonn6jLTV76esgfTXhBE/oGZZjfRicOPU6
	 uiCivAGM1BzMlBzyFvms8AE6Pw21RaR5ECJ/UtTC1jEf+t1u0xf0cV2BypCxVxe5GNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797175513;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Provags-ID:X-Spam-Flag:UI-OutboundReport:
	 Content-Transfer-Encoding;
	bh=Vzk2fjjcb+ZPheCeclRN7BIUVxTJRvIbMr7oxL7sG7w=;
	b=RBcyE9JCDDC/EGgdiqzXgqpll6C5rvihF43aqzF38/9yfIpitUeiLn3viIfJG0j/MUMr
	 PdWsau/9rtDOK5fv2OBU2YwhHPth+fkN2XUZdwGfYJW5crDJlHRr5g34vu3ZCmv9cc7B+
	 kIoBevEKKB8aUG3IEb/p+O/nbW1xf2HlfwwpzKLnkCSoSaghETlE4LvtkpP113tRfHRTN
	 +icH7YWNXhIFJr1w2xkU6AHxcJj4w33+gaaDtUV2mtxyMEZBivvj/BinlARVvk2xjcOJj
	 fM6qnK63H4gKCuoRFvHnp95Bt+cKYuXtI3SJrWTB7D58iDJaX/SJtolaU8BAIoVlC3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmx.de;
	spf=pass smtp.mailfrom=gmx.de;
	dkim=pass header.d=gmx.de header.i=oswald.buddenhagen@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=mzDYRKYa;
	arc=none smtp.remote-ip=212.227.15.15
Received: from mout.gmx.net (mout.gmx.net [212.227.15.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B002A606A31D
	for <git@vger.kernel.org>; Sun, 13 Dec 2026 15:25:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B002A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmx.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmx.de header.i=oswald.buddenhagen@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=mzDYRKYa
DKIM2-Signature:  i=1; m=1; t=1797175510;
 mf=PG9zd2FsZC5idWRkZW5oYWdlbkBnbXguZGU+;
 rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
 d=gmx.de;
 s=s31663417:rsa-sha256:W+Rs0fsBWPR7ZzcDH1LYh0X6TeWO
   bAHJNSoa3LAoQzY9UUZI6bUIfXLWb+t1GpJw0WwPPhrUFXxVHkWEmRk9xI9yaFsHj328ooC9w5u
   VTIwEL65ilK8iho4F3Gr8QXcNVupdb+E3XSz87xjadZgQ+kgPPCmgYQBz3i68QsYAeHs5cM2llW
   MeQ8qufqpLV2IrH41QiCPI+G48PByC5MVNVJWXRSgqotJ1HKyktTw0WsM7O0ozAbZkMKWP+tYht
   91lHty2fURZpaWfiMNPCoI3G/6zpKwuLkJVOq1eKrqH6gi6Kgt/2VKfJJRnfbxiih8sIIJ4HFFK
   EbQ11r+9CJ4bWQ==;
Message-Instance:  m=1;
 h=sha256:
   sWAzhRhgS4047up+8rYYtTC/muNq4CwGGX3TQfql7xo=:
   Vzk2fjjcb+ZPheCeclRN7BIUVxTJRvIbMr7oxL7sG7w=,
  sha512:
   RwPLX/tm+IonUYs+0abR/j2thOVebAOD9DDOcKX6/YxpnK9JTqnVdtapyJ4uQPMZ+1yRB+D6j2l901cwYu0pxg==:
   2ndJ/lOkn9FBfFhPgWY9Lss3muKO9p7DbL8paTTYrMOZK6R+luFGCEREhe7giT5rDVEHZNYnNDV5bDg8OowaXw==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.de;
	s=s31663417; t=1797175508; x=1797780308;
	i=oswald.buddenhagen@gmx.de;
	bh=Vzk2fjjcb+ZPheCeclRN7BIUVxTJRvIbMr7oxL7sG7w=;
	h=X-UI-Sender-Class:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:In-Reply-To:Content-Transfer-Encoding:
	 cc:content-transfer-encoding:content-type:date:from:message-id:
	 mime-version:reply-to:subject:to;
	b=mzDYRKYaINHYMUDZ9/a9f78PX1d+qLZ9OvLtT+UlMYVSx/+hyk5iDSxptW8QKLcv
	 9Dq+HLMVoFAu0yO5QzSRkO8IarZNhZ51ZXNDa4bb1z3g587OAzmERyMn1PMIdQO/P
	 ogYmO5A6o6MycOVJ7CPfJWw6xqlfeoTrNJVwfgQq5za5IPVDp1gpSa6+5Tel1ZSBR
	 h6i94yKC/Vyd0ZUssj2UmXGLJtyy2lz9v0oWBEzGpe1EAHrxWWvVqDGLC/KaQsb63
	 1JJHgBF3+iYfrOQCvxODDQTLSDlhcUVKesWfDXICm7gVLmdZH64WZSq5jS8f+woKq
	 8B49056PlzIfP7uVog==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx005
 [212.227.17.190]) with ESMTPSA (Nemesis) id 1MKKUv-1xqr7c3gqd-00QxjZ; Sun, 13
 Dec 2026 16:25:07 +0100
Received: by ugly.fritz.box (MasqMail 1.0.0, from userid 1000)
	id 1xclRj-Il1-00; Sun, 13 Dec 2026 16:25:07 +0100
Date: Sun, 13 Dec 2026 16:25:07 +0100
From: Oswald Buddenhagen <oswald.buddenhagen@gmx.de>
To: Hamdan Khubaib <hamdankhubaib959@gmail.com>
Cc: gitster@pobox.com, git@vger.kernel.org
Subject: Re: [RFC] git task: grouping commits into named units of work
Message-ID: <ax6407oQQW3pXF6Z@ugly.lan>
References: <xmqqmrqu84q4.fsf@gitster.g>
 <CADEUgpDr6jEW8pCwm75q0UvTZ32ZbHCBZkCHuaxnwFU=buwcGA@mail.gmail.com>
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
In-Reply-To: <CADEUgpDr6jEW8pCwm75q0UvTZ32ZbHCBZkCHuaxnwFU=buwcGA@mail.gmail.com>
X-Provags-ID: V03:K1:8PQ84wjGRwHYD42DToLdlwEZPaR2YFW4irmlzS0gE80GLS6LUsm
 QgpQAkhOpWT3adJcqa0BJCRsJyRhH2rwBlDKnvWQORhIh/Ycn0dOX2bqzGkQ9fFikK0Fx+J
 Fc+MYAuA5uborO9eaZmTx76Z7VS6rb4YwyzBzoL2DR8P+1KwaSctaf/6arWMtus8OVjcpI5
 gcCP0xAZszX56DYfSN8Ew==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:SwQysy+r2TM=;f6X0fmirepwPaYyYQ345ZkNi/Sw
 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
 ==
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 12, 2026 at 12:12:28PM -0800, Hamdan Khubaib wrote:
>Thanks to Oswald for the pointer to git-gpush. [...]
>The difference is that a task's name would travel with the commits
>themselves.
>
assuming i understand you correctly ...

technically, gpush already does that, because it has persistent topic=20
names.

this also works when round-tripping via gerrit, as it uses its meta data=
=20
for that.

obviously, as git has no formal support for persisting branch names=20
inside commits, the info is lost post-merge. gpush's email backend=20
doesn't support it either due to it being pointless so far (no standard,=
=20
and no round-tripping due to gpick having no email backend yet), but you=
=20
can easily add it without starting from scratch.

the real challenge would be getting this standardized in git.
this is basically complementary to change-ids, so this is the discussion=
=20
you'd presumably need to piggy-back on.
your fallback are trailers, just like the regrettable status quo for=20
change-ids.
