Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.144
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796841747;
	b=NyuIivM4l2z5EI3NhhcKVC9gdCt02rCgiOr/42WsEjMQ2/2vU2K89GXcyaffgRyc5amN
	 hlJe/mgA8B9pds351vKzh5aI5Wu+nmX5Zn7+baJSoFxkjAlBTpukk2K0joDU8I1iL2T6Y
	 tgXt/R/o22N+CG+jVkGeW5Tx4GvnpMISC1pF+c9WU8St2q5wBvbvk0/QHgTaBBkIX7EN5
	 IRALD1wfYcsFtf67yk5dW7ohVAAGuj7kaUKVzIHTibc37chd4H131Pw5DtWxh0OV/WRJR
	 hUsfzrIiUfF3ctjPTZebLctdoxCGaKtHmP4Ap/4Ip8BUG/PsCdVAg4yTdsJhtWmkzAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796841747;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Mime-Version:Content-Transfer-Encoding:Content-Type:Date:
	 Message-Id:From:To:Cc:Subject:X-Mailer:References:In-Reply-To;
	bh=e174o/ZBYjJeKMx9tBL0+6iINVVwdq3lMSFIjmRj6aw=;
	b=ABr+WuA9TLpgsapbtlJ5/Ja6cqRwIJ9FE6KLy7MQ22Wc2lHcuefFpPkROU1AYBeTJB2U
	 AKU7FVRmK4SdbJqa0unGbVc1xnxdm6n6zUSYR5OmfXAO/otOajkMR/7fiDEEnveG90U8n
	 GyK31oiBGbMOMKSYrk7Nf5Vwtt/jL/Qs+IgQsfsimRASxcTGgFOnB1TouF8JeI/JspJAu
	 zJ0iPRfER/rvmQ8SfP108QDeMjnCJ8ElCI3dRocNOLqh36fEKbp+nQ7N/xmsWdCkpNc/t
	 X0le5u4gaEoV1s87+mY/0J0p72NJwJubm+kH8oJzfsUt7xkXLNuRP3AYCz40z7rlMNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fastmail.com;
	spf=pass smtp.mailfrom=fastmail.com;
	dkim=pass header.d=fastmail.com header.i=@fastmail.com header.a=rsa-sha256 header.s=fm1 header.b=E4t1d+bA;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=FsQ0ZNp8;
	arc=none smtp.remote-ip=202.12.124.144
Received: from fout-b1-smtp.messagingengine.com (fout-b1-smtp.messagingengine.com [202.12.124.144])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAF45606A31A
	for <git@vger.kernel.org>; Wed,  9 Dec 2026 18:42:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CAF45606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=fastmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fastmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=fastmail.com header.i=@fastmail.com header.a=rsa-sha256 header.s=fm1 header.b=E4t1d+bA;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=FsQ0ZNp8
Received: from phl-compute-06.internal (phl-compute-06.internal [10.202.2.46])
	by mailfout.stl.internal (Postfix) with ESMTP id C9C231D00075
	for <git@vger.kernel.org>; Wed,  9 Dec 2026 13:42:25 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-06.internal (MEProxy); Wed, 09 Dec 2026 13:42:25 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fastmail.com; h=
	cc:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1796841745;
	 x=1796928145; bh=e174o/ZBYjJeKMx9tBL0+6iINVVwdq3lMSFIjmRj6aw=; b=
	E4t1d+bA4OBcbot0l82Qoh0SCh91Tz3jmVsvmjSqkWRkpUJcIIXc0y5alizntvKm
	r8aHQGX60doS5iTPW0p5okI4rLJhHyhkd946zgImtZMPFl8KDrpwiozC/AwwNALc
	99X3CLDV45N8jUa49ku/LrSbIH71AdjPUzl6Wu350Uzr6NwEhRvXpvyrPCpYigis
	LlzNWKlAa2zpG3rTJ370QmT/kLow3xJwz+s3sQC6wJmJBBeEotSjftxE6EOB2ne0
	U8jUc8sjidGPMJdtEuHDQHhkSWWtI7AuugGJpVbN9zDMbQYexZTOZjf8mBD3myDW
	2lgqnGo/ngyWMnRKONmkrg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796841745; x=
	1796928145; bh=e174o/ZBYjJeKMx9tBL0+6iINVVwdq3lMSFIjmRj6aw=; b=F
	sQ0ZNp8QbKlNTJqfILgOQMvHHdf6y4/TihYQLnRWegsqRr/xJgXBSitpTc+PaBbX
	gzbzvU/4YZVD+hpz8W0V5R+b/a/cLWFJrVZr3e7r1E+L/3FtBmxHL4voeK5Y98Ey
	tH90hOvmnDmjh9HBZiR/oMUKruI36gGDwhCfCkz2A1Kxe/5KH6G9hHPAtzhZ+IX1
	KaeV88sucznsLiU6//QcA8gNj7mcK2JlJBLi3XCYAz5NmVKrSSFTTg3hqRP/J7d0
	o5ZDTZv7R7wUqsUAS5i6yJfOA0Fdm3uxbREWBVFRQl7oDzxjS3Fg9nRneSjzmQHF
	RsBl2aCe7NAGn5yvqeCfg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=fastmail.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796841745; d=fastmail.com;
	mf=PG1hcmtjaHVjYXJyb2xsQGZhc3RtYWlsLmNvbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:AOVoWloWN9tByAR3ArERXgEsqsjrUz/l1zF0om68zibofY6
	JRWeRvsUCMmo99glynDMo+b4QR9tINs89knyktPV3DGG0XM5rgSXgTGMCse9sbvi
	MtRXz3JyAIeirR9KSluJ4o45x3dcPFeVguwfth87siJu1EPp06VC5vo7WfLC5uSD
	e2ZKAJxuFSghGzBTtAveQ/fK5YGBOHcg2+eOntnj//Crp2/bckT97NnaO3yFYbQy
	wZVUShHCZ67C6XubcZPicPg8cw8tjwfEpYM9D1bYMIpQ5M0hSA1wrRZ6ugbrte7f
	0FD60R8/+/g11Onx6mgYvVYf0gymq+BCU+FfdtQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:lSHmcfqtdLBUCDjKfORl6JFgnM5aQMTrv0/oGBZBzYA=:vL7HVXuhucWPjYfA0ygzIWksxTgWkRudo/3xrd1omnU=;
X-ME-Sender: <xms:EKEZa8J56pGRfYOZ6qHiaCzgWggJ6MU38wyl8cG_Chr5Qq7BSsIhCA>
    <xme:EKEZazAKP2DVeFyDD_9V66DvL6ZUq4BDmxwN2SZ3H74vK32A1JeW3ay5FgTbpDx-K
    z3Jxdwqjgn8FjMX-o5ld-Bth_OtrVuDHt4LwInQMkAfH9-qZFte7u7t>
X-ME-Received: <xmr:EKEZa1AJUUVsPAEb5EdNJE8xftcOTm8bNzufTTJFH_J5oEAoAQSjDprO1yfdUM2oaYUN_r75gjtUMSWvEw5xrScE>
X-ME-Proxy-Cause: dmFkZTGbYhIVVebGgxoFVEHTWpVR88TXJ2NDhMyCsC4Z0D+EWNlm9MKAEI3Ed0bTa6JelE
    GSw+2Os8koaCVgKyaa+aBIqpIPyAI5Mw6VeCTj1D8ISDaZK4NBoxfXgf9dn0pfX8RFdGgG
    wtiWUMFgh6ecZfJKcYHDIfvuAvcfdHQIN5HvLqhOfXaepH3XZSM/JJShdE/uZxY/AAGTHu
    0q1EQxYvl+VsES3ZgqxVwKAMEUQ9/M4r/Rv9qPteok5QFK/uDS1zkfUl0YyaZxKG1AyDVG
    PzhGgqd419GljbeHZI2S8ckF9rjk/2YZzq8ux9I1Vy4EvsWuHMysgaLRz27x3JVuA4XjPf
    8IB7dYX0SQSLQLBnQO0cOMw81RZaUxlkbA1OWlCANvkj+ywH1/7XEHcw3ObXfeW8nM05mI
    IZ9Tx+kcS5DUTlt7p1bJSmGyyWbCmRNGL2Y3cA7UDFBrqzDAIMRYfFqGThmOXVIeZ5ksRo
    1tU15FALnkZsslYfeHPY6S1edaWApIVNnJJMJd/LIySQAKYFNmVZDieVKVCqwCrBq/24wz
    6oObq1wl/isBrOfcOaKiZQbRoLq5k1UpcrQEcsPmuNYSwRs7h3HHEIsrQ87b+bscWZtucf
    M/wQUoIhxKJpGGTtaWiAI+dEs+46YuwPSJOpz9PShBZlhiH0prF3xvwCytCQ
X-ME-Proxy: <xmx:EKEZa1ABQM1h519YWmGTpHEtL7o-wm7CIjH1pc4NmqFXc0sOXV2wkw>
    <xmx:EKEZawosRLC2epruQmCtEc_YDNfrT7cKOLtakRXqyneIAoVUrcPZnA>
    <xmx:EKEZa_kVzJVEp6lf9J5OOVbY9WkaUvKkYD9qK2NLW0WaYAs9xNiCtg>
    <xmx:EKEZawxZaKk7MYFIlxB6ogBn09z75zrFBYtlX-zsMGxA4faIZS2nyA>
    <xmx:EaEZa4QnnyQc6VV5XmIDIv0wS6UXBCooagePUevL7nRbhZiDzC-Uth2p>
Feedback-ID: id2564aa6:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 9 Dec 2026 13:42:24 -0500 (EST)
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Wed, 09 Dec 2026 13:42:24 -0500
Message-Id: <DNGF8LRBSYN4.1JD8H4JECNRQ5@fastmail.com>
From: "Mark C. Chu-Carroll" <markchucarroll@fastmail.com>
To: "Patrick Steinhardt" <ps@pks.im>, "Mark C. Chu-Carroll"
 <markchucarroll@fastmail.com>
Cc: <gitster@pobox.com>, <git@vger.kernel.org>, <jltobler@gmail.com>
Subject: Re: [PATCH v9 1/1] repo: add filtering options to "repo structure"
X-Mailer: aerc 0.21.0
References: <20261118203519.2379494-1-markchucarroll@fastmail.com>
 <20261130204912.3538746-1-markchucarroll@fastmail.com>
 <axep9Nd90aj4sUzy@pks.im> <DNG9PIXT1PHJ.P2KGGKIMW711@fastmail.com>
 <axlnlGhC4DksNn_N@pks.im>
In-Reply-To: <axlnlGhC4DksNn_N@pks.im>

On Wed Dec 9, 2026 at 9:37 AM EST, Patrick Steinhardt wrote:
> On Wed, Dec 09, 2026 at 09:22:23AM -0500, Mark C. Chu-Carroll wrote:
>> On Tue, 8 Dec 2026 07:55:48 +0100, Patrick Steinhardt <ps@pks.im> wrote:
>> > On Mon, Nov 30, 2026 at 03:49:12PM -0500, Mark C. Chu-Carroll wrote:
>=20
>> I've tried adding the ability to do optional "commits" parameters to=20
>> "object_type_disk_usage", but it doesn't quite work properly for negativ=
e=20
>> filters. It works fine for the positive filter test; but for the negativ=
e=20
>> filter, it doesn't. I'm not sure what to do - I can remove the=20
>> "size" figures from that test, and just have it look at the inflated=20
>> sizes - those should be the same, regardless of zlib versions, and they=
=20
>> reflect the filters?
>
> You should be able to emulate the same query with git-rev-list(1).
> So you can essentially say something like:
>
>         git rev-list --disk-usage --objects --filter=3Dobject:type=3D<typ=
e>
>                 --filter-provided-objects "$revs"
>
> I think that should work when "$revs" is the same as the revisions you
> have passed to `git repo structure`.

That's what I tried. It doesn't work correctly with negative revs.=20
The filtering appears to omit something - what I think you get if you run i=
t=20
for trees with revs like "branch ^master" is the count of all trees=20
_not_ including the tree associated with the head of "branch".

  -Mark



--=20
Mark Craig Chu-Carroll (@MarkChuCarroll at gitlab)
*** Software Tools/Math Geek - Software Engineer at Gitlab
*** Work Email: mcarroll@gitlab.com / markchucarroll@fastmail.com
*** Personal Blog: http://goodmath.org/blog / Personal email: markcc@gmail.=
com

