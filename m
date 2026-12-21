Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.147
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797864470;
	b=hM88fb2uYKL3pkYTV9LmnItK7nZcwehJRLseATw2kuvTAY6PYkAdZWEBCPTnP/XR9EBt
	 NdwPDtxhUreftZPCLd3QkOYL5tuRPV46qex8AvO7SXJOsHe1o69yL0+7x62cFS7gkZwoJ
	 X3vsRrPf1+SB0hs5iVI31CDEMPQHxlN+Qmqr6Zo5MplJ0TEGffR8D48VVK+N+EZemergR
	 aRTdNK1JcR+R4/CvzqhP+VpW5WjBdUcg8qk4/LgiPrFeXvstEUB8LYjmt083d9ksbOQ4Y
	 wguxxtxzbHq8s+O4njWgPSWkA+9kzk1SCs5qT6iUxza+kopa3VWUJcRCqbED6pezgdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797864470;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Mime-Version:Content-Transfer-Encoding:Content-Type:Date:
	 Message-Id:Cc:Subject:From:To:X-Mailer:References:In-Reply-To;
	bh=JdGlyqviNiV0Lncqo+YJ/6BymmY134m84bOL7B+BNnk=;
	b=KhJa7ptOL7C7zaneO9oUn9wHgNag5Z/VpMOJ0crPsrh1sUM6owkxeG10evd+Q1L7WyP7
	 pacGpjoQbqPhgeqwmkG7iMJksEHCZ3up2viOop86XtCZ7PGQUD4T6/6GMOvdqLbn9iyIU
	 bMCAix5/Yno8gl+5tfSQUIjPkf0RoH1EA9xhJm5n+aKjcKJSb6XQRgOOYc/jS5BxnIcpU
	 usd1b6KjPv/z0cR5NftsovATTzdSkYyVq/WZhjdj9id40/V5v1Uy7ZtiZOJ4VwRB1hbNW
	 VPFcVXiidbt5QU8s2tsjYnJuqwNp7SP0oBGOmn8truKYAn/g5qv+yrV/PMUTsJ1CcDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fastmail.com;
	spf=pass smtp.mailfrom=fastmail.com;
	dkim=pass header.d=fastmail.com header.i=@fastmail.com header.a=rsa-sha256 header.s=fm1 header.b=BUzTx1wS;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=Ugw0P+9b;
	arc=none smtp.remote-ip=103.168.172.147
Received: from fout-a4-smtp.messagingengine.com (fout-a4-smtp.messagingengine.com [103.168.172.147])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D566E606A31A
	for <git@vger.kernel.org>; Mon, 21 Dec 2026 14:47:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D566E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=fastmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fastmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=fastmail.com header.i=@fastmail.com header.a=rsa-sha256 header.s=fm1 header.b=BUzTx1wS;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=Ugw0P+9b
Received: from phl-compute-01.internal (phl-compute-01.internal [10.202.2.41])
	by mailfout.phl.internal (Postfix) with ESMTP id 2068DEC01C7
	for <git@vger.kernel.org>; Mon, 21 Dec 2026 09:47:49 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-01.internal (MEProxy); Mon, 21 Dec 2026 09:47:49 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fastmail.com; h=
	cc:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1797864468;
	 x=1797950868; bh=JdGlyqviNiV0Lncqo+YJ/6BymmY134m84bOL7B+BNnk=; b=
	BUzTx1wSETW79zWlXmTFEqmAqbNCcG+5o0Y/VzDYRduXH8rMqUx1VwWJMKVINT4S
	aP5J7flRRraj/nQlI7XcVOw0TJ1ZFXfS1UWsFIpUCAkUtLGNKSQtGyrg0P131CLI
	lDrYsiESCG2BYVfHr6Z7L7MPId7pmbuwTKtoT2kGsMfBDxJLlULJLQFs1HhLdx9d
	qMi7L7mHfyHrANzi/lwKrbExSPyhM7CGS4j6t4jQEirSiSQeEufmQxwIC/lnoDJJ
	zJH0uEYpOvGVYdcX3uoBtAO3HM9YHLpNeqCDIDLi+TxYlmWshsqESC3jEaozHwyt
	BhExMeIqnqZP5ZgSGKDLNA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797864468; x=
	1797950868; bh=JdGlyqviNiV0Lncqo+YJ/6BymmY134m84bOL7B+BNnk=; b=U
	gw0P+9bLOleGIavcHq+kmAHnpPCpML10H19fpUcAGNOc/S6kvcvAhJIrCpXyzpz9
	l9y2XYnI8fKIjMlG8cLx6XQx3SPO8iEcbCx2FY/1ReQNrR4ds89RNFO2rmfIq+dX
	/273gzukSYGa3n9eep4VbAr/pcG1Ry4695MwLIzkOOKb1JiomU5jMMk9n96b6Jab
	I/3b4Y6VKtvi7zPUHLnLJUlvBxW2jo4pVNKWQa+oq7Q08wSwecuw2dLv96fwcoGP
	Ql3Fl3dg1GHG6cltjmRNN13bu4iqEnHI/UTrj7j0Hps+OtKBeEcxsrXPZA7yNa0a
	Jkqjrz/My4ISz5PR3/L5A==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=fastmail.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797864468; d=fastmail.com;
	mf=PG1hcmtjaHVjYXJyb2xsQGZhc3RtYWlsLmNvbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:IY2GQ7StzEEDXF1i3iJVTo6GoeYNqgmzE76re0XVmRBb64c
	uMmoQW2auzpMNTGUCICSFt5LUDA5wfTuaTpEiyJZTn1mJTVm5ZC79k9LfUoKIH6I
	A6vlNrbMleJ/tPQV6hfbA+mpZFoUmeIKYY9DHQjz7rdTCXpO2Rf49H1IaGcRxSbG
	l/xq6EMfdymtl4EEoEC+FQiXS1Se1zzEBn8yZTizNKVZuKIeq9pUtxqHLfasrdl/
	G/yPEL41LTpABrwNoCt6hqbSkzUb3aDkFlB6WgGA3fms3p+/v8YQO7EUsAfnwBUM
	LviMC0HHXkB3C1oUagNz5NtUV1XOodMy7NAGYGQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:amiVckWbO35CXYjOjkQKLiUdqKfcAJoRbPIaLCG+oS4=:SfmD/NU2xEUKdiF0ANhQeIV1wosEkUkWtu3XaKAoaKw=;
X-ME-Sender: <xms:FDwpayyjK7agAmBbcQK7Xyyu5RwuAKTh567BtIb27Foc6PWA3bBZtQ>
    <xme:FDwpa1Lo6nTt2tRpVkNCr3rH3rSW7eob2LknILtfDa1LovzlxOQGxoC-EH1UpU22U
    Wh9fT8DgHuOLdb6FsiCUhU00DljEP12zBcfHkvDtwlTB2pZe7-i-nkR>
X-ME-Received: <xmr:FDwpa8opab-bejdyI4WAhBX9blqgWsLkBj7CTeKumD5MKWr_SwbmsykAV4spvIgaW04pOND4N6bdDtx8h3EBg-jO>
X-ME-Proxy-Cause: dmFkZTFzFz2tifCKsFygP4/17JFbqSeHeVpeKhtldzuZPZsYzN9MNeMccZMnwi4tVk7a6X
    9W1e2A/t+V3elSAVkqTGflmW90y/0Q3fg/6+YmxSxbs4mDYcU6Mmgud5UTt/aNXjmMOa+L
    +D6xPuViXeZXFHRN2/FY6mV5DdH9xLxmHrKkqV7GVeBr06J9jMI8NXZgSvTfPsH5xfy3X+
    eekZJPYpCJ5WmnHhu3F6VuVsqRM0/1kkaJoyT1+HmavxiAgdritEy82+iWro39gn/TgqQb
    2Lky8wXQj2vVOWponD2gyQonY9PJkXy1SoTBwUYgtxtoSTLfe9qC8CwsM1pL0a6+kiDil9
    pZ8/McQla7RORh5mBHwb7CKWsC7rLKbrsTuYqVLy5733+daSfbILHkTOJ0PcRM9+q1wzPG
    GQ3E2X6H2gaoUI58HcJi+tSD8MV8fU1aNUBVTL9DsD7v3b+BqXgvtykXWMPqVNO47ziy5h
    a9PVo2pBRBVsWa6GmqPwoL2qmZzRgqYrIB9/kdDHRiHN9Or1/mzyCGQMHNJOcgJ0H2SYik
    WDoW69OTwSwT+dJYjEWpor7Ypf4xoMak1WWAjkk7EuAbBCJpCbHZkc0zPv0xTbYLED9ZbJ
    bOKNSVPbZrL3RMCJuMsvLknKnbjRRIRZMWXmEN2b6mLHP9BIdynaYUq/svMw
X-ME-Proxy: <xmx:FDwpa0JxKzO-G-Kpj0leMfdLw4RjjEK1Vbu_7417Vco9M6GuYEoO_w>
    <xmx:FDwpaxRCLqtQwOSeUMdcu1eu2rKLDA72xV6uredsd7VBwm9HlhKXcQ>
    <xmx:FDwpazt0fLhP8Xih3WjLC2vIG8xwFQZNBcLhknotdAABJeggofUM6A>
    <xmx:FDwpaybHBwRswpZmkFxIyuIL7Q52VVnm2oeXY6PqGWHX8Y0V7gY_oQ>
    <xmx:FDwpa_Y5Cc70H27C49Huchdts5pNY_qIyhCMGMqtGdyjW4SzNkMrX5mp>
Feedback-ID: id2564aa6:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 21 Dec 2026 09:47:48 -0500 (EST)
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
Date: Mon, 21 Dec 2026 09:47:47 -0500
Message-Id: <DNQHRIIL44U2.ZQ2QTGY9N0NC@fastmail.com>
Cc: <gitster@pobox.com>, <git@vger.kernel.org>, <jltobler@gmail.com>
Subject: Re: [PATCH v11 1/1] repo: add filtering options to "repo structure"
From: "Mark C. Chu-Carroll" <markchucarroll@fastmail.com>
To: "Patrick Steinhardt" <ps@pks.im>, "Mark C. Chu-Carroll"
 <markchucarroll@fastmail.com>
X-Mailer: aerc 0.21.0
References: <20261130204858.3538546-1-markchucarroll@fastmail.com>
 <20261218191446.181355-1-markchucarroll@fastmail.com>
 <20261218191446.181355-2-markchucarroll@fastmail.com>
 <aykm6gPP_1-w2lPg@pks.im>
In-Reply-To: <aykm6gPP_1-w2lPg@pks.im>

On Mon Dec 21, 2026 at 8:17 AM EST, Patrick Steinhardt wrote:
> On Fri, Dec 18, 2026 at 02:14:46PM -0500, Mark C. Chu-Carroll wrote:
>> diff --git a/builtin/repo.c b/builtin/repo.c
>> index 84e012f83f..1a5b9ea9b5 100644
>> --- a/builtin/repo.c
>> +++ b/builtin/repo.c
>> @@ -823,9 +828,7 @@ static size_t count_tree_entries(struct object *obj)
>> =20
>>  	return count;
>>  }
>> -
>>  static int count_objects(const char *path UNUSED, struct oid_array *oid=
s,
>> -			 enum object_type type, void *cb_data)
>>  {
>>  	struct count_objects_data *data =3D cb_data;
>>  	struct object_stats *stats =3D data->stats;
>
> This change is certainly not intended.

Sometimes I'm such an idiot.... I fixed this, and the whitespace below -=20
and forgot to _commit_ them. Damnit. Sorry. Fix on the way.




--=20
Mark Craig Chu-Carroll (@MarkChuCarroll at gitlab)
*** Software Tools/Math Geek - Software Engineer at Gitlab
*** Work Email: mcarroll@gitlab.com / markchucarroll@fastmail.com
*** Personal Blog: http://goodmath.org/blog / Personal email: markcc@gmail.=
com

