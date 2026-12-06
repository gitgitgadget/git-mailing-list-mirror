Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.144
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796598355;
	b=JTR5teVaP3yfTAvzaoWfZb8Jsfa6JpWJZWpHLzeRc1cJpQQnVfO1uY5VqgCUM3n+KIB0
	 CLvUK75kx35u1SolIBdWKuX1c7dcXb6mk+QlQxQbiEv4NPx1c91M4G6FEBfjpIDj/OBTk
	 8eNGsJUBmiTYxOS6roe862MWnie11R476lUszd3lsAT6YQcZzfl7HKbcEhTyTMiOIDZb1
	 pXzuZgYTPcqvv4BbA1tADR7brHX55B6Cp4ODgWzO+joZCuG1itykYSHxKMYRpwl4FQGH7
	 dtm5OyZgHNLjdVAvxtil9wDvfgratobLu14Q1oiCMWWXkZGIaUU4T7qgUWzOrNkl/TA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796598355;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=ZfwS4TZsElAzQ5pBVmTDToZBgOM9PSit5igf27majNE=;
	b=PQLyoQSrmXemoIBJvIGAnu6v8IPrphnERHO7I6198FIUiB1VDp1v6hb9/20PCT/MyQ3X
	 8Nc36F0Hfcy8YR/WylNpKqxgSh4mdfsLnXLS7Y40/i9L+vjOfQ+s69ucifKBkcnysD+ge
	 PPBD7aJj8xga6xobCzPjL3s6QGNJKhF5d2TzBZ13fmr8CSrXD00oB27CMsIbC6yzmVevS
	 h+ts2HguGYhQUsUecieH9PlkpCOBZsNmqXUgytMsldDwXsZkWWehUOzOM8VNzlQyTSt4d
	 BWOu6qdsx1z8KWyFsxNhaPkOTCd49yQBv2X0h8fFqNcO8Mg76MtdylGCg0m+W6X2WXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=fe4CNFDV;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=XqR+ynL8;
	arc=none smtp.remote-ip=103.168.172.144
Received: from fout-a1-smtp.messagingengine.com (fout-a1-smtp.messagingengine.com [103.168.172.144])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D800660A2628
	for <git@vger.kernel.org>; Sun,  6 Dec 2026 23:05:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D800660A2628
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=fe4CNFDV;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=XqR+ynL8
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailfout.phl.internal (Postfix) with ESMTP id 28122EC036E
	for <git@vger.kernel.org>; Sun,  6 Dec 2026 18:05:54 -0500 (EST)
Received: from phl-frontend-01 ([10.202.2.160])
  by phl-compute-02.internal (MEProxy); Sun, 06 Dec 2026 18:05:54 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1796598354; x=1796684754; bh=ZfwS4TZsEl
	AzQ5pBVmTDToZBgOM9PSit5igf27majNE=; b=fe4CNFDVAsXZn5iZVLQc7lrmjg
	tXN67BLJFrjrDZSTqVMfhYKTtTzQcp4p+gt1XtXJ5Jw60mzIFWvCx6vnkRKrodL/
	+BX9CzB5CBa/PAacgGhKMvf4ClmHB/ncoZb6HuSlNTZCgclO5oQ+QQ5AU6lo0xTX
	rwxzD02ihCDZR5Yoag3HEWtibnkFnMrkgksC/uKuLkoRe86kRbg9ir5PlmYizRJ0
	dYSaLwgb9bsb6bITnR17Xso2t8EiW0VpOFPfSP8vfTh6UmiXRMNWDMRZ9BxMi7/l
	VhxvIeAFsBz7vbVoWdYvze4sgs0GoDUb8RZ74oFk5RKHLKskea2B4GRws/Uw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1796598354; x=1796684754; bh=ZfwS4TZsElAzQ5pBVmTDToZBgOM9PSit5ig
	f27majNE=; b=XqR+ynL8G+4zgZBNXg3prYvZhqBtvQ9FYGD7RCpzPb2/01l++PD
	m92s0HRI6OfOVmxlj5dDKP6yf/oCoWSt3WoC15QGgS0bXJdFx4Xy6YqN0haDVMzT
	QKhEORRAT4X9pqrZrbzLuhEgQLmTrwpGezhzMww7iQgECgY2t6Rb4/Q0fylRGoL7
	l9MK+p7LVYAG3DeCBcpsuexyzLb5hViwjPVj8uIyASClsOUCf8RRumnpRjFozK1X
	qzdedNaLjme91w0nstu2xVMWM/THNMO5wqdgiBGkk8L8vaB8qXJihodr6h0vYAEs
	2BRFjPE19P29NcNdfA+AIj512vu6n1+z3ZA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796598354; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:Iy2qWQ46c8FGBkSGLmYOgpQbg7+Euf6CBc3AS7Rl31slBje
	I4mrnZZFzhK4COQCxYVS2//mHL7he5eGxA4aKqE74woPmV1TxiSY257+9scNVKBI
	VOl8YeE6SgJDlKx8wUcohEUaFRcnXdHAXADs2/WWrmivcY2O/1BSW7Vm9RLaQZ0/
	EmB6tjHLI/89g0HHme1BFvwUIG4I0FP8c7EAldNSQg+4xWyPzYLh9INEnNnSPyyg
	eU0n9GKjWggyvsSquW1Qv4bHvKwCgOgPlkE3nlpn7pES/MafdTL7Ic9TqH8jRbnP
	4Ex0fyG6qDe4Q2XWcffsbXTP+vdPSHRGmlXU0kQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:YM+yWTvbKOKlCv+Sw9OcS7hJ35JAgSm4DMQf+XaHQxw=:0S/sABPjDzdDknvKGYOlLjYSdFf/Y1FQh/MT9P3c4Vc=;
X-ME-Sender: <xms:UuoVa60XVcvKGxFOmc4bJVQaZ1arTkzOzB7nj_3ym_CXgYQ-fSBFnw>
    <xme:UuoVaz9pKfu62ehBHHb74xq172ey1QUxADlN0R5qMaEz65TUe5mGyMriS4yk1FUVH
    v9H8r7AXAvaCx9aeOiKAxuwj5f__7lja6ORCFfqle_C6Eg4skUo468>
X-ME-Received: <xmr:UuoVa7P8VnDF1cov5qY_9Q1F1BpjZv3PTfjXLYWZ6tsO0ZZyEt29Pt4YCAaBvbWflFDwHdtRZCC8dnNH8nDjShuG2G4wu8AUXmaw>
X-ME-Proxy-Cause: dmFkZTF7UM4hzBU3cT++hSh+TZkCVnFrnhxJCw79/xTKjm7ZV4e7YH3FT/WdHgFSImwXdG
    eLzvHBNGJ0SROdfEpmq+7JnYIXOonjiSq67pfM0zbuZP8V/EQkFTNUl1o/zeJ49gNeJCJq
    tG44SkS1XTkO/r59oNXwHVU/UWCIg5hAiz+2JKwcIr78nNIFp6U6CIpikN3TIil6lXSwWZ
    Jx4RE3z2Ksll/Erwx7Z/vemtuzAKQZTb9Wz103dYRmMlseF/zezQX78Hh7+rRObmgIp1l6
    KH70RFSuQWssLb7vufhdUzTeXu8zz3aMkI4j4vsoG5SdkScFXOmiMoRJ1bEjjfSRdjnOax
    LbASWE0U4dRrkpiZuW8ClDVDbyo8Y3HOxYfpgoQLoZphHlLb46/161puKDWVB2at3b6suU
    drrtIidVdi4qI9acHs/RKtysOrb2QjAjkQGhVAV0qAFzUNNoIidtwl9nludNaG5JWGsueA
    RFxqlGZaZixhn5CFWovcaqF0AAHu6qHwMihN7z2JKr9BeVmA7VLIZgeL4VCuzsdKvR8Uub
    CbFHFistjTMNDvGKlQ9dPDt1BadtVoJGgAVIqfFKOv/7hvVdiAsZeMpYRhWfh8Q1QOt+cx
    FqhpVb+4OFSHwj6uMc0EKRNTjWz5rrIOjy6wKMhs2vGde4Kr7HDSxfaHPXIQ
X-ME-Proxy: <xmx:UuoVa3eUt7DvV4CL-ibjJhuZCV9Uv8s5TAQlr643veUE_XnCxZq5ug>
    <xmx:UuoVa6XdVnISwVrlpjd4r0YnvRYiNUJHlCtAsnbJabqjHALJ63jBig>
    <xmx:UuoVa_j2NijIrE-0VXjgm2fWt517zR8px4snvAA_8ugWNEpctmrOew>
    <xmx:UuoVa58_I5S-42H_LgCk6eMcfn7wtZKSPBvEUm3WWaHnobj4JaTPEA>
    <xmx:UuoVa1u__5CdxVO-V3ogSMwtQODSGdwX1ynK77t_Om3Q_yHUsK8Y7gI6>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Sun,
 6 Dec 2026 18:05:53 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: Patrick Steinhardt <ps@pks.im>
Cc: Aman Ganapathy <amanganapathy@gmail.com>,  git@vger.kernel.org,  John
 Cai <johncai86@gmail.com>
Subject: Re: [PATCH] reftable/writer: fsync table after writing its footer
In-Reply-To: <axJjW4vzZnafA_z-@pks.im> (Patrick Steinhardt's message of "Fri,
	4 Dec 2026 07:53:15 +0100")
References: <20261204022550.17883-1-amanganapathy@gmail.com>
	<axJjW4vzZnafA_z-@pks.im>
Date: Mon, 07 Dec 2026 08:05:52 +0900
Message-ID: <xmqqy0a2c8mn.fsf@gitster.g>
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

> Clever. It's nice to see how easy it is with our unit tests to exercise
> even small details of the system.
>
> Overall I think this patch is already in a good state. Thanks for the
> fix!

Thanks for writing and reviewing.  Let me queue it and mark it as ready
for 'next'.
