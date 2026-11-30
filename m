Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.147
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796064529;
	b=kDl5ME+5MBSdaeuWDykeMK1HaOXPboncwxkhzKslqI5eOFKbeUj5EXpivfh7FDqP32/T
	 DI4dAoCDN0+LfbzQgxaREzCHbjeSBXE4D9R2Mq3vLKhd3GqgN53PcnnTrpiVMyH5ktMD7
	 NcyiIoPydwMIw4l3OCvHGuh6VPHV9EJF9oIBw5jmXkaf4X6f/EjfWV86jF8cepfF5korB
	 p71MeMfdKC+TV+rebNwUKp2lwCAfTqzfhl3AGtSSXwgfurqIutGrTMgS/5xjTtUsttNaF
	 zhqnPmtBB9AI0mKlrrsRzXqCeRN0or0jGQ5Pkbld6LivxEbUTwMfUPb6hY2N3OLK8uQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796064529;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Mime-Version:Content-Transfer-Encoding:Content-Type:Date:
	 Message-Id:Cc:Subject:From:To:X-Mailer:References:In-Reply-To;
	bh=rIgU0KmWCGuoxRaTcK6R88DJwm+BtvyaWPy1GrtuLgY=;
	b=RpcWVSC4LvaJUHnGq05GS2KVoX7k+eJia1VwlCEtqJbHyW6Nn0hEdc9K0HDUiXT90dZU
	 jmPwyjPB1uQDR6rj9FReFRg8KZrIOfw4RMMGVoM9gGlACBPMjLlB3wltTb84mJpm4pl7N
	 sSH8DItwo1kcS14bkeICidVIejX+iqx5MzFhz91+aOiLBjcg33TZ8xNxq0Ja13R+J/j6+
	 Se+LtFpt1SOSRhApbVNB2VSImsfcsg0H9JjpLoYW0FMI5tvkzOLN08Hmkxrt7qeMC+yD7
	 P/FpBr1RyGsdbM6BFysjuhDr+Zh1mLayN8eGw9MKONLPZWb/PGyMyeKzPTdDxmyINVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fastmail.com;
	spf=pass smtp.mailfrom=fastmail.com;
	dkim=pass header.d=fastmail.com header.i=@fastmail.com header.a=rsa-sha256 header.s=fm3 header.b=JP2rQfn1;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=YRPBZ9Vt;
	arc=none smtp.remote-ip=103.168.172.147
Received: from fout-a4-smtp.messagingengine.com (fout-a4-smtp.messagingengine.com [103.168.172.147])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A46A5606A31C
	for <git@vger.kernel.org>; Mon, 30 Nov 2026 18:48:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A46A5606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=fastmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fastmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=fastmail.com header.i=@fastmail.com header.a=rsa-sha256 header.s=fm3 header.b=JP2rQfn1;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=YRPBZ9Vt
Received: from phl-compute-03.internal (phl-compute-03.internal [10.202.2.43])
	by mailfout.phl.internal (Postfix) with ESMTP id B0080EC4E70
	for <git@vger.kernel.org>; Mon, 30 Nov 2026 13:48:47 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-03.internal (MEProxy); Mon, 30 Nov 2026 13:48:47 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fastmail.com; h=
	cc:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1796064527;
	 x=1796150927; bh=rIgU0KmWCGuoxRaTcK6R88DJwm+BtvyaWPy1GrtuLgY=; b=
	JP2rQfn1hyU3zeYL1emI1om+nc2W4+ls5+m3CKfI1bzPuXlVpi9PjZUo7+WClwCG
	fvvbwMLamDmETDlEJ5swBbBb1UYPxEmY2LUggmmcnJGtkUhOn7Wrro/Ln457n3hT
	4rgDTxd8wUBVDR+g9aJMVmeRfnobN6bZUgeqmVWStmXA77feptBx38sfAQ0yXpMt
	SPWD4SdpKIWGehQX1OBVNzTdsK6Ma3Kx6XxD2hB295ql5ET7DypsHz+KOYY7pWQ/
	epLxXLPlrRgdqM487ypN12x86kQDp69MHaz3YNO1gIDQEHF7pJKcwZIx823+fVa5
	SGeYVGrd3ycOM/gRti3d1Q==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm3; t=1796064527; x=
	1796150927; bh=rIgU0KmWCGuoxRaTcK6R88DJwm+BtvyaWPy1GrtuLgY=; b=Y
	RPBZ9VtsYzNyN2vq7J5WbEFp1jvLT5siRY3x+lzNObdNmLoKOZ7bU2Uoeykh/0Ti
	8qhebtHCkLnC1bHnKkjS3bl0kzcjmSaEXbWocMSTmaU+MMf2FX/lhGHGyfjj6j/V
	+DIkWFRSELsJg98YbIzTjtsihqQueL86Cqrn/u04z/NlMWhI9E8kDgqxAv0wQc4v
	1kqhWYOI4CI07r3qoMnPt/Xaa8O/u7UaznJIcu5Uh6qYxacZiKRY8EI4jVHLKr7J
	7vQa1LXEDv17l8F5ancMXuzQldsqqHifsvyWILl+Jm0OCibBI77wbqbTlAuAOnc7
	XoLdvpJ+B09Kvbw3phBgw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=fastmail.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796064527; d=fastmail.com;
	mf=PG1hcmtjaHVjYXJyb2xsQGZhc3RtYWlsLmNvbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:LXWaCB5+Gmao1hE2vNMBeNJ28rXc11G3seZJdCh97M48qu4
	B1A8RChpg8R8BvsjGKGziFU/nCXxkd+HOMfxypGvEE5Bq17dy+MiAV/jm1ZOGns6
	IjHMRhZSFsqD9oGKyhQPxnd444RIm8tosNS2mowrcMH5OGawMdUVpkTN2WuzSgAJ
	yvIspyUehCx8p68+3IQyTrRGDGGcMxYjOsqpYgTAKP9HOdKRALQlWXkXGHwFh+FM
	Rz39GMZT5Ucl7tXdWYWokOW3fU+YLh/p3o6NwX9S5vBkIVhbIL3CATvVHiqG6jYB
	eRr2aciPz82Cefwu9E3NV1wn60rKCXmOVO5xifQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:9/eEMddyJLbqy1A9ZkzHhi5p2zJMbrSuBRzU7QSUgnc=:8vgTrDjdr4z3zu/gpmZRK18UhSLpMS/kH/RB5GSBshg=;
X-ME-Sender: <xms:D8UNa7mUNuqy5mAsWx_BM5s_uvZ7EW49Jf0vhQGdfKsDeEKsU8w5rw>
    <xme:D8UNa2SAOf06z7VTKZupAlnRC44wLvQu5SUpy5a_WD2zo9Io_6r4hRfL7vPnvKhXL
    CjyFYWrANYhXZDc5qqjAM2MOLu2FmnslOqMlr2U7nPcLU8mYVi13wgY>
X-ME-Received: <xmr:D8UNa_CKg8PT2GDxfWGisE23yc6c2Oh29M-6qgowho5JnSqvt3MABWR5apqfQDLpu6tGz2g3OnNv6r_2o623d3_o>
X-ME-Proxy-Cause: dmFkZTGqw4fMluwTQgkvHmXQon/6YkDzWKtY6P86wWk7K85KnXEnGGGVpHqVUU/ytWMt+K
    z4NfnQIzunsEZtYu0/gL8IG6QkMWV06FfPT85Q2datLKy1b4yFJB4BixQzcSLDblcrASzr
    RmqXRN9fiCohgn05ThFzKwg1Q31uMbzNxfx1+FB1WQCPJ3HM2tBKlIdW9LUHbUKefYkldK
    tcLZS/UyPyFi/Tyd0jqw6BHpiwcWBadzj8vnPefG2bh359GA7aEOu6OsN7S0nsIWuX02Ci
    vZeiporHIAvw7ciAiGJYfLMKcAoUR2UIx0bvGXwrwr8PZkc/WVbbvIDS/+1LgdNcHo06R/
    +WOA81TvC1KHVrFEGeE2zGS8HYpj6Xm+lzL/3bN2h5V9ZveH3ZoiISnrVglmT2DJIdvssj
    kjgZf5ktKjhQBkR56+aamv9RpkaQtKErzN8/f133e6ConIcPYZzS6YC+N6nlvbslvWqv3N
    Yaio5dAngcOp8uULOlj5pOQcqWjlzjkfldyp/T+Xo2fqXf7djdoqhiG8v6D++PgKxncbkx
    8LafLI+xspqmQtxyRKIfehdUMLzOM0e5puhxtmfQMBL+EgMHW9Q4ujL0moBnor/9HDFiJT
    wkSaTsDJpC/JnCY8DhNC4S1E+imNF5mzSrl1x3aeCtPlji//yPyjtp3mMysQ
X-ME-Proxy: <xmx:D8UNa9RL4IvXGERAOPPvd0zrCBZqL2s2yADH0X3zg3Xi9l194Bisfg>
    <xmx:D8UNa9o8cjwZyVIn1MX-jXzj6boZf9uVxTsKQZjPKAtHcIzTDo6otw>
    <xmx:D8UNa_xF2Y4kzgVn-9A36P5QFpYFMFyJiBvELSrutpP989ce0WVu9g>
    <xmx:D8UNayI-hoEAuu_fL70y7b-1yoUg-c0Ly8eiGoNWZcMIrwRVo7CMKg>
    <xmx:D8UNa6QPQv_FPY9vVcGZpf2ai77BD4ZYndjV0CFAZ6HukTIQsLYfKSTW>
Feedback-ID: id2564aa6:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 30 Nov 2026 13:48:47 -0500 (EST)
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
Date: Mon, 30 Nov 2026 13:48:47 -0500
Message-Id: <DN8RQL4KLDF2.DMJ9DQS9Y13Q@fastmail.com>
Cc: <git@vger.kernel.org>
Subject: Re: [PATCH v5 2/2] repo: make concern thresholds configurable
From: "Mark C. Chu-Carroll" <markchucarroll@fastmail.com>
To: "Christian Couder" <christian.couder@gmail.com>, "Mark C. Chu-Carroll"
 <markchucarroll@fastmail.com>
X-Mailer: aerc 0.21.0
References: <20261102-b4-repo-structure-concern-v5-0-2d8f37b70b75@fastmail.com> <20261102-b4-repo-structure-concern-v5-2-2d8f37b70b75@fastmail.com> <CAP8UFD39_1Km5JL9tZu1L+JDYxG5fyfAoLT1X55km85P=-o+BQ@mail.gmail.com>
In-Reply-To: <CAP8UFD39_1Km5JL9tZu1L+JDYxG5fyfAoLT1X55km85P=-o+BQ@mail.gmail.com>

On Wed Nov 18, 2026 at 12:36 PM EST, Christian Couder wrote:
> On Mon, Nov 2, 2026 at 7:39=E2=80=AFPM Mark C. Chu-Carroll
> <markchucarroll@fastmail.com> wrote:
>
>> +static int config_concern_thresholds(const char *config_val_name,
>> +                                    const char *str_val,
>> +                                    const struct config_context *ctx,
>> +                                    void *cb)
>> +{
>> +       struct concern_stat_threshold *thresholds =3D cb;
>> +       const char *concern_name;
>> +       if (skip_prefix(config_val_name, REPO_STRUCTURE_CONFIG_PREFIX, &=
concern_name)) {
>> +               for (int i =3D 0; thresholds[i].name; i++) {
>
> In the previous patch `size_t i =3D 0` is used in the `for (...)`, so I
> think the same should be used here.

Absolutely.

>> +                       if (!strcmp(thresholds[i].name, concern_name)) {
>> +                               int threshold =3D git_config_int(concern=
_name, str_val, ctx->kvi);
>
> The `threshold` member in `struct concern_stat_threshold` is a
> `size_t` and that's where we are going to store the value from
> nearest_log2_value() below. So it seems strange that we read only an
> `int` from the config. I think this should use git_config_size_t() to
> read a `size_t` instead.
>
> Not sure also if the whole feature is supposed to work on 32 bit
> systems. But maybe Git on a 32 bit system just cannot reach concerning
> levels of anything.

I agree about the size_t. I'm not sure what do do about the latter=20
part; I think size_t is semantically the right type for these values,=20
but it's true that on a 32 bit system, size_t is probably going to be=20
a 32 bit value, which will make this go awry.  But I don't know of=20
a good solution for that. I mean, I suppose we could use something like=20
`unsigned long long`, but that feels really ugly.

Thanks for the review!

           -Mark




--=20
Mark Craig Chu-Carroll (@MarkChuCarroll at gitlab)
*** Software Tools/Math Geek - Software Engineer at Gitlab
*** Work Email: mcarroll@gitlab.com / markchucarroll@fastmail.com
*** Personal Blog: http://goodmath.org/blog / Personal email: markcc@gmail.=
com

