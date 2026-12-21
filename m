Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.154
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797828189;
	b=pj4bLd7S1oEVigK9H2Xh8oq6ecx0O6odTGpnQL54ygIoSz6ST+AZHi3RLB9XSmgtX6A3
	 ubv59VUdwknVKIOEcN2tSjYWxqOA6bm32FLFB843yabE3RGz6VBLVsxnjursJ9Ba2O0TQ
	 JDoFGcPQKIP84lhuLfIf5n/ForVHm7vgVkyydfb0k4XfUFhgs5tUn4dGbrIDBvCR4nSjh
	 jiI2c/5DjRU9odloR5RQbL3C9MaY1qX9xis1WlW5uwcNJpMoIo+QH3mbgyKVFuh4gRM3Q
	 aK1dhiBHZ1/YcclwHQ5gSHybpEIccTRDzmRvvWB+Kvc/H0hf/xqoJqyaf/5ftnC5HSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797828189;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=yZV5n/5kgCKlb/z76oKIgc4GrQmtVWqGEpBR3YOU7zw=;
	b=dQrI2VH3PO2y6cd3Lf/6xfGI6AwE1ZzhKkW6j70wSafjqLV67pkPGHyiaoNDuK7mNBLE
	 ddNWLX46NxiUzy7ShiFuo5CZM7hgd8U2RlfEZObVsl+OPB83hKIGD7BewjEYlTJ7xDCN7
	 gab6ah1REO77TesgdhBI6/3XUJHGFHLM212862xdWZyfzCN1tNVh1xh6jFaVvxrBbNsZU
	 ifgvvP90FR0weq+NCRCkX3oSB2TNA9XxpiwGJdt1/ivsmDM6kZ0ZQaC9clTEvvxsY3Edz
	 pAtIAwWxG1AxZLak7GDWoaRRvQO6Br8Kgra+ayNhZw2A6T6kmPfHpPhXP+IMLjaVBsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=cE9sXQz8;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=CL4KeABe;
	arc=none smtp.remote-ip=202.12.124.154
Received: from fhigh-b3-smtp.messagingengine.com (fhigh-b3-smtp.messagingengine.com [202.12.124.154])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8779E606A31A
	for <git@vger.kernel.org>; Mon, 21 Dec 2026 04:43:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8779E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=cE9sXQz8;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=CL4KeABe
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfhigh.stl.internal (Postfix) with ESMTP id C3E257A0119
	for <git@vger.kernel.org>; Sun, 20 Dec 2026 23:43:08 -0500 (EST)
Received: from phl-frontend-01 ([10.202.2.160])
  by phl-compute-04.internal (MEProxy); Sun, 20 Dec 2026 23:43:08 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1797828188;
	 x=1797914588; bh=yZV5n/5kgCKlb/z76oKIgc4GrQmtVWqGEpBR3YOU7zw=; b=
	cE9sXQz8zp3EfVZBctJK9UZ8rXLL8o4uRdOmKllFOeesYsxzmpEbXXyPS6vNzcYj
	FFNJjFPd1TNUMWDToSXkYMLzjs90zPZitK8H+jWDXDNa8O9Ihox8t8NS92lDzRjb
	CElYDdUZBO2H62vUvXcaddxQ3Gzlhw53L3j4A4hlFy6W0ylZsuZIhO83nhD57Rhl
	4pWMDRqZLGV4XLqqz+flcrb/nkYWPJHWA5h5rU4FVvzm9PVFiMGcFWakAmhH+wMy
	ObyX7qz35D+WR5PVHbaQsdv06tTDPI8rkqwWAiSbrCvWlFGdfjG7RRa6TfcDbwQZ
	D4RlUVE/eO1IlXIhvfDk8g==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797828188; x=
	1797914588; bh=yZV5n/5kgCKlb/z76oKIgc4GrQmtVWqGEpBR3YOU7zw=; b=C
	L4KeABeD9ZlegGwU/sKJPpiT82t9cMc2RNdDn2qgCwDEtTR62DjKW9bqxV/GG551
	gpsfASVhUTW/HkEmio8EjGN6rn94a0zzOsWi6zDuCBAKgS7Ou6YJUZIq5vhULz8Q
	vYgPdocBB+tcmu30pH2v2VLJ6Ja311V6WLUnpDrx4oegfbXm8dzMS8HktgrKq0Fw
	P3b2jJc7NN98MUDwjBco9R1ZrpWdmZtp9iqM3THBH+ymKIUcCzkxCw0nMdBPx8bl
	ymCrdrJAdHux0HDiHC2veCyY24MwtAfy9n0t5CT9z1mwcULf2oMWbgrVaI9f2oaa
	4TgNbqemWF0ymhxFG7cjg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797828188; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:OKWiL68cA2TaYLqh97HnIXkdKz4XCZMVmzhmThTBjTEhI2I
	wrmX/XV7QgPmkWy30Z+KxsCc1WNF3GvogerFZ3coQmtGWd+9RU9ZjDboXxli0zPG
	fFLcSE/2nboNSf3i4X7cIvNYWbiz3rueAytCgl7pIW/IHYBhwj2YOKSmZwplH9mG
	4bKK9JKivLY9F8FRpO2vpLJG4m5bwDx7MQ+t4RG5WdhaUn8LtpnURcrzbvY/g0C0
	+4S5gbipuug2v/O2gZkzIwEPPi2QvP97Ce6ZAEtCw4N1CZJCXrlwLziyE9t/T77Z
	ZNhGh1FjvKOnLWD4iAZLYGpgYvm1H3DYwAPLMRw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=13;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to,
	user-agent;
Message-Instance: m=1; h=sha256:RGa8lphXX2HJJRzYP2+Kwql2XQbAzZWbWgFDXT0xRhk=:0Uy8n7uhObEBNnBomOnPCfch3UUmyYgXG0+kKOIjxmY=;
X-ME-Sender: <xms:XK4oayB803zalcd54eeZ1EwtB9qbX1-vYT3b9r5DjVaykxnPGfzoJw>
    <xme:XK4oawPbgUzwFLXLl39NG5yy2cxKqV9WRy-IsMnAJajkC6BkhJ5Zj4waoyizuEw66
    DV03FtbyvbWLELuuhwJUdhQ3ysGYOzxzE1LXTCT8Mm-HhI8r-Vj>
X-ME-Received: <xmr:XK4oa_ZMlgdi-2KLPJ9RWTQ92R3f95FsO3uiXN2hAkUtinJ5lW0XueObnfFQdFQWdK2QdH7jzH-wuqz5kJOaB0Au4po4wphg6Q>
X-ME-Proxy-Cause: dmFkZTFunjwprjanAudI9DiPwh3G76GSlvN7q+3Q8l4G3WDvbnCy3zFEWVHim/85PfBMLp
    1nVUmYSsQhEAGIhGXOpQEk8mfGFQ08RvvpLgVUWfyZ/pqLCKTH5bSM8NpA3unj23jkmo0f
    SOKT6xiuR9M388ESItx6OEGeBNuS+ZbcBExOXI2hOIR5JsF7TOYq4V7vjwNkq+HcKkW9AI
    qWNq9q4pnk6F/aF3EXic9mhkx7NSnPTObfYUb3042U6SU378JPfZ1NrunGk+54NL9FNbQf
    kWPCmZPRhutx3uLxlVAuz/CIvIm4pyteG+BMJJ8cWO3HiWOUlpMwT3Zo1NVrMs7TXoBbiB
    1IO+7p+SRsdJdDjJVoXkqynm4bpm6LQpw25loS7VXKAzsJcyA1e/qYtdl6s9piL8DerPl3
    PbIos7g1JtL2sdmePg8CmXppfpKDEPqxvPFZpN2X98lf/0UaLsxewjT2t52znDdQO6H5cp
    pYuUuAPYfLj5ncjNpbgRtKopgVIh9gyJFKiODfsaSD2TJ7IPWPfkTCvspOgdM0VSvW0g3+
    m0ZyFyP8vNUrTIJBSCLVazNC28Oql/W/MGsVmQYCY74Vma3pIHqkWYuKAS+m611p3iR2j4
    zR24YjbGAp9Lui1McOp9uVViHJSkyZBZNMn9AqeFZheB3WylMofFkpFzhWOw
X-ME-Proxy: <xmx:XK4oa3s42W41pi4l4gLpK5ax9NYnxVbpNzAADabYXU9Sd1cBCVrLjg>
    <xmx:XK4oa5NdFX0uPwMDL9ZlP4V3ZM1s33hv1r278y-FhWQIayqbxatjIw>
    <xmx:XK4oa24I38Br6VV-rkq0GnR7l1w6A6_NS5MQ-bKoJdCnP7V5xqLeIQ>
    <xmx:XK4oa3Th-bc7ziSCS4xNvPaLzv646S-z-SiPFmWkr8E0wZqVyasXHA>
    <xmx:XK4oa3mXsT_GP3GwrJSAoY2pe93CZpQtPhw6Fhp2gv5VA4729PjIAsWB>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Sun,
 20 Dec 2026 23:43:07 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: "D. Ben Knoble" <ben.knoble@gmail.com>,  Julia Evans <julia@jvns.ca>
Cc: Julia Evans via GitGitGadget <gitgitgadget@gmail.com>,
  git@vger.kernel.org,  Kristoffer Haugsbakk
 <kristofferhaugsbakk@fastmail.com>
Subject: Re: [PATCH v7] doc: add new detached HEAD state guide
In-Reply-To: <CALnO6CDDQ9o0CBKLSyBOu+PN3ugyApiLevYjxmjn3_gw1S-XLw@mail.gmail.com>
	(D. Ben Knoble's message of "Mon, 30 Nov 2026 09:32:05 -0500")
References: <pull.2250.git.1791384721919.gitgitgadget@gmail.com>
	<pull.2250.v7.git.1794843180501.gitgitgadget@gmail.com>
	<CALnO6CDDQ9o0CBKLSyBOu+PN3ugyApiLevYjxmjn3_gw1S-XLw@mail.gmail.com>
Date: Mon, 21 Dec 2026 13:43:06 +0900
Message-ID: <xmqqo6afmeg5.fsf@gitster.g>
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
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit

"D. Ben Knoble" <ben.knoble@gmail.com> writes:

> I think we may be nearing (or at?) the final version.
> ...
>> +There are 3 main ways you can end up in detached HEAD state:
>> +
>> +1. `git checkout COMMIT_ID` or `git switch --detach COMMIT_ID`,
>> +   where `COMMIT_ID` is a commit ID.
>> +2. `git checkout v1.3`, where v1.3 is a tag name
>> +3. `git checkout origin/main`, where `origin/main` is
>> +   a remote-tracking branch
>
> A small nit, probably not worth re-rolling for on its own: what do you
> think about backtick-quoting "v1.3" (in part for parallelism with the
> other examples)?
>
>> +Checking out a tag puts you in detached HEAD state because `HEAD` can
>> +only be a branch or a commit, not a tag or any other reference.
>> +So `git checkout TAG` will set HEAD to the tagged commit.
>
> Related: I'm not sure I understand the rules for when "HEAD" is
> backtick-quoted and not. It seems that "detached HEAD state" or
> similar avoided quotes, but the rest I'm not clear on.
> ...
>> +Here's what that warning looks like:
>> +
>> +-------------------------
>> +Warning: you are leaving 1 commit behind, not connected to
>> +any of your branches:
>> +
>> +  48c09f6 fix bug
>> +-------------------------
>
> Is it worth mentioning that we can make that commit findable again
> (and not garbage) with "git branch BRANCHNAME ID" (or "… HEAD@{1}")?
>
> Other than that, all looks good to me. I do sometimes wonder about
> lots of "include" documents in our documentation (vs. having a central
> doc and having, say, git-checkout(1) refer to gitdetachedhead(1)), but
> that's not something we need to deal with in this series.

I was scanning the "What's cooking" draft and noticed that this message
and three points it raises have never been responded to.

What is the status of this patch?
