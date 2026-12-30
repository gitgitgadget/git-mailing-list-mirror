Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.144
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798594513;
	b=NK48zCjp31Tn8+jQrHVNRgsQDNwMsai15lk3xOxfuiburuoidmZeG+sUu4XAIYiP2d8y
	 wZVnLsjQWJMM3Pz8qOv1XXucsNCo22BO6Zy6XLumdFhBmY0sAcsG/wSzaJ2jG3tTsBjrF
	 cZI2+PQ3rzXddC16wfbHQwvDmgf3jwxcHug7BO/9rOPfge0sYwAd1TPssaeK1V/7WsYnu
	 MWJRhUfSliW6cAP/zO0xyIToQo8TlgZWobdKba8q+kyXI6oQvcu0vA98wicaxitoAlSdQ
	 6agB+Bbx+8aaotLHOq+tvJX8YPnZo5BaMeW4Q+PLD49RyK3HZ2qwzmNYeDLsiu287hg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798594513;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=/hWF8NgHFtrUq7T2gmn6ZJiTihFPYbKDFgxsXP0/1NU=;
	b=PHVi6BtgPN1sfnq+nn7l0rQT0C+H+nKCo3939VKb1zh2u9t9ChnfJZt1gwz+VkJ47h2l
	 5OPbwALkP2efKSBoOclk+ulss8fKuO6k8wZ3/Y98S+17Crd083cMNIrtYdH+o8bWIldr3
	 EdZaegbzld68UGxOOR2O+ao1CnA4T7N6/dsuyejwk7dTIW6xrEjfKV4Llkg+GVFWm0squ
	 /5AipkLTAmvctLxvcwS2KKCDccmXdiMUb0SH4nmthVeHtFZCVL0JBGXCZvxl+ahOCJchV
	 NQpF8EZ9TuofrPF5Cx6uwytrD9omjzC9CwzSUJq1VpPfVsUhY19RcXYH0edmHBN8lfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b="e6r+T0/+";
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=eTTQzaGA;
	arc=none smtp.remote-ip=202.12.124.144
Received: from fout-b1-smtp.messagingengine.com (fout-b1-smtp.messagingengine.com [202.12.124.144])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02388606A31F
	for <git@vger.kernel.org>; Wed, 30 Dec 2026 01:35:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02388606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=e6r+T0/+;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=eTTQzaGA
Received: from phl-compute-05.internal (phl-compute-05.internal [10.202.2.45])
	by mailfout.stl.internal (Postfix) with ESMTP id 43BB41D0014D
	for <git@vger.kernel.org>; Tue, 29 Dec 2026 20:35:12 -0500 (EST)
Received: from phl-frontend-02 ([10.202.2.161])
  by phl-compute-05.internal (MEProxy); Tue, 29 Dec 2026 20:35:12 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1798594511; x=1798680911; bh=/hWF8NgHFt
	rUq7T2gmn6ZJiTihFPYbKDFgxsXP0/1NU=; b=e6r+T0/+A5wNsVMNz7prbyM1AK
	uc/KZaR3ighBWtk6oZau2ot6XpsedASPQbh2n/e7xM1kXcBJQdpLVjMPazbX8HZG
	M1QWsW7PC/MPljYq+3pldU3nlfoeB9C9Mr9BKtedXsncG7e+SIQtx4T+gchkm4m3
	1fF+GCWujoJJ4jAAa++fdo0nH3f+/EdsyHrvetIJhJhcGOoeYGZs41ySBJfo4ZsC
	pAeixoNyHOIH2N/HQKYDAkcdcpMq7o6ODu2quZ6TJ7EdBDwcPBoKzIyhU6dMMPGz
	NupthJxkjbWe+/g3W/23jUIn1HcGWRZxgreiC2ctx1XZKovoTBuMJzWRPteA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1798594511; x=1798680911; bh=/hWF8NgHFtrUq7T2gmn6ZJiTihFPYbKDFgx
	sXP0/1NU=; b=eTTQzaGAaRzk+Ym8/bDwq5RGifFgTLf4LasPeSPFHkPWQWnLI0p
	TEv+T1kRPvgt/NOXTc7YPBhwDmhPj1MfHKMoXEbdwDwHGXAw38OP+AEbiPBACNmK
	Q72hECGS3UBVQOXzEEA/L+TatlJX4PSwSS7eSm1PycNsCGq2SVYNkCR9eCAn1lEG
	5yD9jOBD47065gSomKXLPsJ+E6j/txIfYaZKyibid9eYAR8z2gj0PnzgyAnmlMZX
	sa66h6UbFf188e+UHvMlEXeEU5MaPcioqIgVh0WUIPGeGyV585Bmn8eKPp5l4Ox0
	9LapHs237w22hRq5kRQea4QoTkBki88DN1g==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1798594511; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:I3LKor2PSyi4j+6WK9YPQDkN9QUSL1SqfEJ24CehhpaCFOH
	LrHdebFRWcO+aMjGD0tyfkprIrgjMJBaOi8EvmmwmBjSZ/YYATzVtW36FYwliNRG
	IhCtnrkaqLy9TnYL/nUjYkOvVWGIKndk1TNJ/dhHqNDTy24cy3+W7aDs2+vH13LV
	ca8XspYcDe2jxkVYiBgPR+BbkU579g6HdoOzBW9xkYTWH1hcIH6vqs1cOOu/ECZJ
	MQeujZfh+Flxffs/U8cr9LZuDI6SL2Eg45eyR1/OzS0nT2ePYvhOXT5aOn16jem/
	K0cRLF4Kz0jW+mKOXUThy9ovevSKGcifSCga7JA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:GMUuz9TZfDg4FGxiNmYpzJFoqtUBi7C+eVQ0nIphLpE=:4sqSU1PyzLM8bI4AcLZttMsRgjJ9ceeVCdDT8P8Lb7M=;
X-ME-Sender: <xms:z180a2z276cq0AQspPM4ddz635uDSVhPqwvTNxJ2ebz6UomvIW3mOA>
    <xme:z180a181kuOcjJb7jPF7-G3XmLQRaCB9G25N837bpt9HjOfvUdvasWlU1kBlsezDG
    3sdiIElQqNEekhWAmo1JqKVl7_dNx5-R79v2pf86bTqISQvtbafo7w>
X-ME-Received: <xmr:z180ayJuix-UWcaWGRRf8qYK-l0HVDTSRdxyjZvDC85wzpQoWfSDgTv4CNUv-Hzg-52lpvDlAUjEkaiu7Daj0nfHZg1e0GDSOQ>
X-ME-Proxy-Cause: dmFkZTGHZt4x1Ee65b3EZe+6hE2eJC7iBZoOS9RkOmX8AJr/1kfCtcrHboa4ryIqbhUeCa
    TrarisGxpKIA7ixigZM1ZzS6wxurrr6x1Z/xw92wzRNMYXd+PasIVgQFfKly5lH8q+IQn/
    fDlkfM3ShYAe26mQnlDXYs6KHp7c37tb3q6m47ZDblmAwCG/yfmEDmiLOCxfsle96k3QXP
    NmJF0u+xxgoN/yRRlBHbHF9W7JR1iTi7D6plTD/xRLj7D5WL1WUNHj9eu+7n1B7Z4Bpd6L
    nzyiml9CYsPD2euF1+oMubyKV3qe1Oihk2gURjJBGJNRZn4b6KFHm4SiH72AXQL27UTdAD
    eirr0pjdGvXq2adfIu/fUHBCLiyvW7PEiL5W9nA/5Oq2bIsQBZdhCjovulxmU0WWpqKR2R
    74HHiD2/2TaHFzjN6SSCPRIGdpJ1RVIjp5ixCx7ZA/MoGkm24JMo6mqaWbz7QN0Yirvddb
    qhFgWEN4B8oPmr2o5Yr9QZDijV+D374dJu6WsB7/FMLum5a5FbSvJ1bLoEDu8MgpnTGDzB
    f9BG+yE4zfPaMf45jPAjj4ezogVULTWnNa+xY5/E88mmj9I9IVQ2fp/1sCw5BnSDPuzO4E
    gEVLRi47P8NoP2lwcwcbqOALHfZBTHQJrmdHAQ/KoIPq/2Bz11vHQ/FO2gGw
X-ME-Proxy: <xmx:z180azfglZovcc9tZNP_kRL-IB5niKso-_YpGypigXo6A2AUxIwiOA>
    <xmx:z180a5-wa0R7UOmM9oKO_GwhxMsNPcQN-9gDBkmvTYjYQjzXZX19iQ>
    <xmx:z180a4osTSboAvb1svCxiwF9ZnLMFbmAybkk5QylK8xZ4J3VpKzZrg>
    <xmx:z180a2BpIG5VPIYHAmZ7L4GAS9jK2ud2F6KQJblTOWOY-lXaXeODEA>
    <xmx:z180axBWATqjkDGtocSIzLjG-fCB3adRWRDsjCVpVQKtgE5QbZt2NKbl>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 29 Dec 2026 20:35:11 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: "brian m. carlson" <sandals@crustytoothpaste.net>
Cc: git@vger.kernel.org,  Elijah Newren <newren@gmail.com>,  Jeff King
 <peff@peff.net>,  Phillip Wood <phillip.wood123@gmail.com>
Subject: Re: [PATCH v2 0/7] Git 3.0: restrict hex object IDs to lowercase only
In-Reply-To: <azLfWVw4V-hyfMIa@fruit.crustytoothpaste.net> (brian m. carlson's
	message of "Mon, 28 Dec 2026 22:14:50 +0000")
References: <20260729233215.398654-1-sandals@crustytoothpaste.net>
	<20260907195941.1024289-1-sandals@crustytoothpaste.net>
	<xmqq7bivmwct.fsf@gitster.g> <xmqq5wwnwqj8.fsf@gitster.g>
	<azLfWVw4V-hyfMIa@fruit.crustytoothpaste.net>
Date: Wed, 30 Dec 2026 10:35:09 +0900
Message-ID: <xmqqmrpn8saa.fsf@gitster.g>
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

"brian m. carlson" <sandals@crustytoothpaste.net> writes:

>> So I did re-read these patches and found some nits.  Except for [PATCH
>> 4/7] that forgets to turn a few _MIXED to _OID, they are all minor.
>> Even though the same person reading the same thing twice does not add
>> much review coverage, after 6 weeks the memory from my previous review
>> has mostly expired, so it would be better than nothing.
>
> I'll reroll with some changes.  My apologies for the delay, but my folks
> were in town for the holidays and I prioritized spending time with them
> over getting back to this series.

That's perfectly OK.  I have plenty of other topics to juggle ;-)
Hope you had a good time with them.

>> Now that I mention it, do we even have such a tool?  'fast-export' piped
>> to 'fast-import' may not cut it, as the referring object changes its
>> object name once the uppercase hex in the textual reference in it (e.g.,
>> "object" in an annotated tag that refers to another object, or "tree" in
>> a commit that refers to its tree) is normalized to lowercase hex, and
>> the code may not be anticipating such a change.
>
> fast-export and fast-import should have marks that can handle this case.
> We know that except for submodules fast-export and fast-import can
> handle the entire case of rewriting between hash algorithms by default,
> so there should be little reason to be concerned that it can't handle
> the rewrite of other object IDs.

OK.  We may want to give a recipe or two in documentation, if we do not
have any already.

Thanks.
