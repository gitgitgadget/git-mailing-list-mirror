Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.149
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798174884;
	b=PtoqF9NtJ4uRDSZaqbRT9Ap9xBh0iK0mKJMVrj6RT4lwdqWarGpCnze007dFRfOxS4ru
	 P3IBuyHlwyrnKAUvYb3UloE0CzHIOKSNE61zs4QEDCzxLUh6q9dMpNExq/xdsHMgJZo1L
	 gGeTZFgb/YZe+cH28rRhQWvShr+d3vd2yvtp+5ZZJEil82aAfcy+zOYobu1mq1yxt9tdy
	 udPRGYEIKWa9uo4Gw+DzElQsxWAhw5OOlPQfhUXrC8dFZTw0ifepWvWQKXnOM5w5eklBL
	 VnBegjXnQBKW1nCXmkWNb3feg4CXOBTUZM8+W6vT/XmMUPeASU0xbUepfrP0QHDXLxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798174884;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=5Uc1iGH/xxqBNp7de4dWNZGO0+G3TznnCjtldo4XzFE=;
	b=Ojp4gh+OTSw4aOgIcOS9HuUTTNYEVUel27+ps4nK5RsB7IHl67fyAnoOhKwkopuSWoVR
	 uFmdanL/mAWw/NN4iBVigWBfgYgdemZ+4QcHC+XIuhjcJKG9yZvt6DMcj+b66tyocIVpz
	 ZIhGpRHRx9coJ/tXGLC+wPDuTBb8qjWoAu7/qhQ/8dmI/mo/DenhgHystwMOl1JAmrjpq
	 Fbt0nXmBSPX5NWQ61nbUsJAYx4R6QrppAKxlmPR4HVdBX7Sg1gHG2IEVpmaoPwbPbLswg
	 tiK57GLlyC6THcxWosfwbpu5LiPzPoe8QVFwS+TDjAH2n1vpsxrNLV8hnGtRlEEgLEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b="Zz/ycYLe";
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=bjd5PMSG;
	arc=none smtp.remote-ip=202.12.124.149
Received: from fout-b6-smtp.messagingengine.com (fout-b6-smtp.messagingengine.com [202.12.124.149])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F09D606A31A
	for <git@vger.kernel.org>; Fri, 25 Dec 2026 05:01:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F09D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=Zz/ycYLe;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=bjd5PMSG
Received: from phl-compute-03.internal (phl-compute-03.internal [10.202.2.43])
	by mailfout.stl.internal (Postfix) with ESMTP id 6E0DC1D000FB
	for <git@vger.kernel.org>; Fri, 25 Dec 2026 00:01:23 -0500 (EST)
Received: from phl-frontend-01 ([10.202.2.160])
  by phl-compute-03.internal (MEProxy); Fri, 25 Dec 2026 00:01:23 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1798174883; x=1798261283; bh=5Uc1iGH/xx
	qBNp7de4dWNZGO0+G3TznnCjtldo4XzFE=; b=Zz/ycYLeCe/qtsI5SueDiDlWyC
	GnbpuACugAFcFYL14hMaWTNYbvwwxmcmtagIbAK4+ZxCsf30UUd93t2/s5Au+iFI
	JRHHwPndiLFeJFwShaXnyV3XOyKEGN9Vh+Wg9tgTt7i1afb9tk34+t+9m7HdPRj4
	SyMOFQyTqJErMq/u6Sp7fKjDHSJ5yIJDKtJA6FmcHfNBSVlz3vpQCjUGVjKujOLu
	75j0cWnMcDTjoG1RfGbRqW9OjID8wHdAEzrYceUuh2fdu48X9jNLKPZeMxGKvBly
	1QQ+z8soM+RI5O7OUUqR8dGVNNIp5ZL2T0m6MXQxZCbAnfg9SiC+HbVsoTNA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1798174883; x=1798261283; bh=5Uc1iGH/xxqBNp7de4dWNZGO0+G3TznnCjt
	ldo4XzFE=; b=bjd5PMSGWSBagiIs3/0TdYIbUOMjWGK2o6hCj+yX/8yUqmyAw/V
	Z9+oiyjE9OFBT7aszK8g4AhlTOl6tqY5T6J4Lbq6y9bMo3l4WmYeRlvEZeGEcOGD
	/grBVAA+3NLxgPRorYjyW7VTFDkfatquvSNw1aYKMAOOmUj8Dwtvw2IxYfZZaL8H
	Z/kYUw0rCEtG7TH+rWC8rnS7CAOAmypjn/i0UgCpKJIohRgtbqRYIJsYSZOpRURv
	wUIdB3/BYGBv2lD6FiQzv6UaDem5TcMic5Ia8UpGlcb9IjimTT2EkOZYEF5jGa6+
	v5n9NDXaW6CXHxQjo+Te+NzifloXCYLO7Bw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1798174883; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:VRufMn9FVnqxJ+UsY9u0cgGVhQ/XYB8CXyxSWf0ArAQzFl/
	KWiZ48XEoQQBHpcDqsMO2Y7dvJigKrsFzspq/8Wh8A3YqRk5C5fqY8b178j95s9Y
	cC5m12BMUJK6Hsqx+QG7UAJBTc7xGJO7n6ckt+PfCiOA5Nj1Wphrl+VleJyjTF9Z
	hsTDxnVjqZq/YlfOH7RjSK06RlYDm/b0bpLlBa3AmftpMgx0qrMOnFOLOzzRRVZL
	55qamq52nExHjT9TTKqc/ScgEJ6q7Ly8TBTwsLEjJpAnWBKwgcH9ODnE3Xdwv1R9
	0MvgcAS4HKkHRtI4g/ztr/lInUANoa8xrOFHhmg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:OBMRirVEFGWF33GF7GtBNfB+cFKylQ4jCZT1PgmfLbw=:5MbX4HB8weRjCx4mCgz36GII6q/fadPo7HJ2duaytGM=;
X-ME-Sender: <xms:o_gta3To24yzeO9FfNk8uvm8Hqa2O0qbjNjyLbX4BgaHjbbp54cPwA>
    <xme:o_gta_zxmNK4jc3bqIAb7OlfFccixGDZAcweHlZYIKqRCc662vwn_NrbNlS2fBYWS
    qAGiEGogCQMSnTvU9rfFDx3nID3-cySMwSyadcoa33c0ZCMYAGwbqs>
X-ME-Received: <xmr:o_gtax1-wR5d66qDPNGcM7z2b8vY6jcpKYKRgCLSa_VrCcLNnnAUxV7NniJZISrm6CO7KQ2sMMH85qsFBaioIj8vk700c5uMiA>
X-ME-Proxy-Cause: dmFkZTEQGtbkrp1icCMVsw+P6LOB4VYVr8Kgsz5rz8Si9bK4JoRJVXIwQfL0FPU01PSmre
    l3e9OVG9/X5v4nzSguOdVfCF4qgUY0HHBkx01BPctCicvzGA/kxUlFLaf8GVJSihuHKX63
    KqAnV+FloFJeva3yjySA/GX0QFX6UYcyzS/Q3pT8o7n4nIFzwL1LHZKyvTJCAYfZ9+ZqqD
    i3P6kbVQiv8jEVOX4jlCGC8Pth00B284P7vaoMbJMYnJfsm3fDAQzUUhxSYuLmAW8xYDIj
    cId0DsmuM0GeCMb/XKp1/n6PPcprfqx3KC6/iiX6ciWu1kBP/AfEoFVh1SM1HTZHSSmHR1
    TmtrK7PnCzwbFdul/DlD++txpOq9COUogEknKGKnBSFqrbqDwzF/Gm3Ep58yq3boCThRlM
    LNmKVS2cbBDKtfNFXRyVr1UyaKl0/GsbBR7l6Xc7wPeAn5tiqmhZkmfyRx7or+FiaZFvE7
    DOtyhUTwlHflpaNaHv3DXYToA4FZGYcPORydoupsHBYQyMC3OVPJ6yxZvnvXgD7bOdlEEi
    SA3t6oVRgod2KEH7kljpgQShqtb9tmixz8mNqoK+LvbMFMlQdkPcpvZrTFyzgnEKu6gXuI
    khCOOGZv2tVXfx5hYgJt3jHM1lY6ZrXsNq2SwoM1WLchvs06lKxU3RjsY5eQ
X-ME-Proxy: <xmx:o_gta17OjDFGreFgHsxq4wTTDJIepb3X-blZQ3FKMkeTjURzbPWTSw>
    <xmx:o_gta8WHRQrw0qjed7pwHiXbrQz9h3x88jxG5z1bNxTcjp6SBvuPuw>
    <xmx:o_gta8AayCXO94kOZHqclIZCvqBvuLtca58ssMkFXfTaPGaAByUncQ>
    <xmx:o_gtaz73Jo_o2yiF-56M8BBLjKxo1J_Ps0ZVY2-UFtr8q3bmDnQxng>
    <xmx:o_gta5WKp4BgPoNJqv-FVuMtfEZnALVIGstRpzFMT7r5Cm6tdZjE_Mj4>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Fri,
 25 Dec 2026 00:01:22 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: Patrick Steinhardt <ps@pks.im>
Cc: git@vger.kernel.org,  Kaartic Sivaraam <kaartic.sivaraam@gmail.com>
Subject: Re: [PATCH v2 0/6] object-file: move logic related to the loose
 backend
In-Reply-To: <ax-x0AkqaGf3QXyk@pks.im> (Patrick Steinhardt's message of "Mon,
	14 Dec 2026 10:07:28 +0100")
References: <20261102-pks-odb-loose-cleanups-v1-0-fbbc86c29693@pks.im>
	<20261207-pks-odb-loose-cleanups-v2-0-7783957b8d65@pks.im>
	<xmqqmrq8iv23.fsf@gitster.g> <ax-x0AkqaGf3QXyk@pks.im>
Date: Fri, 25 Dec 2026 14:01:21 +0900
Message-ID: <xmqqecb62btq.fsf@gitster.g>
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

Patrick Steinhardt <ps@pks.im> writes:

>> I think I resolved them correctly.  A tip for those who try to recreate
>> the merge at home is
>
> I'll keep the base as-is for now in that case, but let me know in case
> you want me to rebase this series. Thanks!

I think this interacts with ep/loose-object-size-checks and
bc/restrict-hex-to-lowercase now, and they probably can graduate before
this gets merged to 'next', so let me mark the topic as 'On hold' at
least until the former gets merged to 'next', at which point you may
want a new iteration that is based on the then-current 'master' with
'ep/loose-object-size-checks' mergeed in.  I am not sure how ready the
'object names use [a-f] not [A-F]' topic is.

Thanks.

