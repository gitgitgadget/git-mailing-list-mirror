Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.146
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797464678;
	b=BKGRVVkvrBbrEIFLcqWRkentVunyxe+zMrQ/WwOKbztNRAx+p57aMGK1e7NbSFCU+ioi
	 JgUv6Pz1Z6ndMNPh4MnqrwiETooJAU5SPboE2IZvL2csWS1uHAVJSWoN37e90eASWl3+U
	 1IucKW5jrQUylNeY47IYJa7I5UoioNP200CEdkUoARVsZj8u6u72IuFxeXW6sEQ0wXJcW
	 mksOY4IoffxmqgORIu/BstF4jtMwSBR3auRhHcrAF8G1jYCxKX6v75I8YEfvFQwQh8qp3
	 Rininc5H02f2h1UVSh/vBP4W+eHrqxQW1ZHXlA0pPFNHtaRXzXKQxWM6aIaGbF0p/kw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797464678;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=ske4MS9Tplh1Go76fnWEY/5Edk8oOBvig6HegTUB4bo=;
	b=YbA8dnLvkyP5P/SeJTTXpib33sNzCF0ZAQM82R6lp2Pv5+yAOt3OdzHfNbCE140020Y5
	 1yWJwYBokwS5nHVMgOQIURUptM3zf/C0HqQB0vb87Ll3U6OHh5KJJvbNUwkYkM64KoY/Y
	 sRVN4sWAVImCJsdDOsZFt8cS/30BmExoIzkyOiwlbMM8YgNMfH0P4QnOIH2qfYRouHu5v
	 Z70FgrKoq6jdoRA36sapKBdXwMezInnHh0MU+XQq8ZlRlnJ8CJus72nv8BTW0tHKZqPwK
	 s9Z4nE/Twu6mngbgvRKqud94yEOcWB6wOPWyihWT4aYZSWjMJPD0bE/wuR+1sT9v8cA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=l2wBwP9W;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=zeawcvh1;
	arc=none smtp.remote-ip=202.12.124.146
Received: from fout-b3-smtp.messagingengine.com (fout-b3-smtp.messagingengine.com [202.12.124.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 296E0606A32A
	for <git@vger.kernel.org>; Wed, 16 Dec 2026 23:44:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 296E0606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=l2wBwP9W;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=zeawcvh1
Received: from phl-compute-06.internal (phl-compute-06.internal [10.202.2.46])
	by mailfout.stl.internal (Postfix) with ESMTP id 56E481D000FB
	for <git@vger.kernel.org>; Wed, 16 Dec 2026 18:44:37 -0500 (EST)
Received: from phl-frontend-02 ([10.202.2.161])
  by phl-compute-06.internal (MEProxy); Wed, 16 Dec 2026 18:44:37 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1797464677; x=1797551077; bh=ske4MS9Tpl
	h1Go76fnWEY/5Edk8oOBvig6HegTUB4bo=; b=l2wBwP9WsEw9908yK+UQ9etdlL
	87ILmWRqpm+hoClP3oPAA44fCWtqB2739lGiEXDCUZtO0tQzZVDLVSwuQZ1lkM+k
	N7NdaG8Q2DAOAyYCxvy3wUOEYwcT2Y2lT4j7uzmL8SGQLmNMuvD8VtYZKKZZcscO
	LzVaa07bIv+1WSKgkHE53kT9xR8FEEWcQ5kCruZ+lbvdl21xivFUIQVXXP9f2wyL
	XM+LmHwuXEncGh77fusXtQT7hpIOnQQ8cko2NOJ9cAycXZTplaO9YXDhMSvFhRp3
	MWoT8vBh9NIW5oADVeFjU9kdAjOE/ZDXNfFOtdaEZ1//cdZLeTcPZUgI95GQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797464677; x=1797551077; bh=ske4MS9Tplh1Go76fnWEY/5Edk8oOBvig6H
	egTUB4bo=; b=zeawcvh1TaRAx59noszQgr79A+i5xxLUoEt/m0l1Bj47wO96yJt
	Kh4FMtzV17utV/BDm5dt3vpiv07KmUoxTuwYZA2MzpXNdNQFEiIJs7EMN0ibLhAu
	Fsk/BzEzmSi6qlbrKDpoQb7ln1a9QOkyROWB71hyuadmqnqZ+41McYWhjWpbl3t9
	YIyE7f6zvO+vYQAWo7NksP9fntWL/Fz6F4lzM62zkh0rD2OJfdc5hJAGVd+FP6lg
	0iAQHN0jKtyEIV+BoZOprcIEFyW3yXTBaooy6vAsgM3YnBZz2oMizywAlEVHokhW
	nboXR1EUB7afN55VWutQdwEMzP5KeRB2bHQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797464677; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:sqmksh8RQD0PjZ+OpP+4tMJnUeU4vZ/83aD6B8QlRSrtYwi
	1DEUTYu+Wcb9jwRy2ZtTN+JX9LFS6AFHnbx2Ubh19cPs4txSdBdWqg7jHpDbKhbv
	U3JnFU00GN1flc3pa8K5uLo+RfU579RNUts6SDM5AcBmuVRxMo+3OQhOV/DFITAu
	rPKb2+MI8b1ChLU4/yOXLomvlZpIOAem6C4HO6n3NgG5mug5wXry81GUk3newOCv
	JvmuGaDixk/eDsoNSKyuP9WNDcbBIa20DehCuoTHpPQRoEVN73yiI2WFty6dNKSy
	g8kDK55P17I/Ba8GlYkC8fc+Jg7KXOGdwYeAFcA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:hnRUH2i4pNOG/cXHmjOSwodoE+NALR4FWg8mIJlCjAM=:gtgGgDMDg7C/yzTq330yz9CN/t9wPJ/P/mizS+bieS8=;
X-ME-Sender: <xms:ZCIja1LPxkNIXLfhlNqZBbUrhjAIwiqiHDKRDVTVt_QNFSo5SzBMcQ>
    <xme:ZCIja4npU2eCBm1GpeTEz6yEHbQf31qdsjQlx2rMyia6QzvOj8AQzPyxT-eIAVg1o
    YRJb9cenZ5tM68AjBNMm_4-HmdGi-_x6HCLZaZqbO1GQaCD_2xKXkM>
X-ME-Received: <xmr:ZCIja7GNVa_bvWYdDzpImG_6Fx4NTcukxaQEgA_shOovvRIT12UtaBb0X7XFscHGrIzgcd-nCT2SAXgpKo6bxOFw3R13m_tL7A>
X-ME-Proxy-Cause: dmFkZTGrmUBEZXmoI1noskt/qDYByodcunnkbsJAa37a+niGu0TOc1HVIwkTsYwe12eNNj
    iUG+dv7ACAKZ5pV3pQrx9Ix7l94MjFd3syXEQ5g9N+kYXT5soLPvZzcFQlyRlVjQrxT0XG
    7j51XZoZ+u9EnwVjQGO8BiJ7Jws5f+e9x9lrwvhwOGvrfjlx50XVusHa83KbQXe9FgHqhU
    NQ2eOZ4VsZXol+arCr49KZnu9DQl3TsHc58acTLt6Uw94SvaswVt0kEDBGfwl6TroklmVX
    4FiUQpV4dF/W1/3NHC6jWWSe2Cf5M0oSToi581m3OxbBWb8dbajJNCTaP3bOFxsWGRsVmP
    G1G2aumTK2Y46U18UdPbZEWtMX+X3Ztr9G3cbmP0Q3MPWhp6t1Xj5Gls4qCKi92oS5g472
    FeqX9EZUbVCw93TvxOaH4uigHnuOHsKZknq2s1+M8eSoppbIv1hhLMnWwd5hU2GgtLZAyJ
    ni2pBmvfXX43C/Ky7tY8y5jXmlhEwFvXEAfQlcKMlLXaNlDG+a2mN0ykN6mZnW4bjrOaJ8
    qVemr0JKjl1zt38bEZEqmxnF9Zy9jr/SChrU1K53nyoFONF2G8pYNlk6C2LrWXXiP++1xj
    zbC5vOA5fwXw05cpIMw8/LCLeoR+IVW/XB/g3bHCnnFD6npqq/8psmVxFGVA
X-ME-Proxy: <xmx:ZCIjawHesIqN6LVT5e611JOBi-QaXSJ8K_y9M8QysTkB2etsX6NsWw>
    <xmx:ZSIjawPoEOaaH9ifJTx27k0MFl3k-ocXOOBxSoP5NNBs0F036oAedA>
    <xmx:ZSIja3H8-qyd9cMch2CweWWxAYoWIewdEtv-cYyI-l4hgbG7gLwcAw>
    <xmx:ZSIja_MLqkmRoTaFcitzV5sos0ktSnUMOqNhkwfurDWK71TLMUDQGg>
    <xmx:ZSIjawl5yOA7CUe88NPk4CBMsUkkZ9r80TcT0UlqreHwdlUct1dg87QJ>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 16 Dec 2026 18:44:36 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: Christian Sagstetter <christian.sagstetter@gmail.com>
Cc: git@vger.kernel.org
Subject: Re: [PATCH 1/2] ls-files: limit the 'git add' hint to index lookups
In-Reply-To: <CAFsHQ-bb3Z9rGXTRK6-BhZEd22UmurGnfcX3jdbdzP=a=D0i0Q@mail.gmail.com>
	(Christian Sagstetter's message of "Wed, 16 Dec 2026 04:56:27 -0800")
References: <CAFsHQ-bb3Z9rGXTRK6-BhZEd22UmurGnfcX3jdbdzP=a=D0i0Q@mail.gmail.com>
Date: Thu, 17 Dec 2026 08:44:35 +0900
Message-ID: <xmqq7bh8yen0.fsf@gitster.g>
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

Christian Sagstetter <christian.sagstetter@gmail.com> writes:

> A clean tracked file fails to match with "ls-files --modified
> --error-unmatch". Suggesting "git add" in that case is misleading.
> With --others, adding a file even takes it out of the set of paths
> we are looking for.

The problem description is probably good, but the quality of the
solution is dubious, I am afraid.

Stepping back a bit, if you bring up --others, don't you need to
adjust the message given by report_path_error() in the first place?  The
error reports that a pathspec element did not match anything known to
git, but the reason why --others did not notice any hit is because the
pathspec element did match, right?

> Give the hint when listing cached or staged entries, unless the
> listing is limited to unmerged or ignored entries or already includes
> untracked paths. Keep reporting each unmatched argument as before.

So this is not necessarily the right thing to do.  Rather, we should
give a piece of advice that is appropriate for the situation.  If we are
asking for 'modified', and a pathspec element does not match any path
that is dirty, it may be (1) did you misspell this element in your
pathspec?  (2) do you still have the changes to some paths that match
this pathspec element unsaved in your editor and forgot to save?  (3)
did you want to show paths that are tracked, not necessarily modified?
The safest would be (1), and if this were an advice (which this is
*NOT*, as it is not governed by any advice.[ch] API helper functions),
it is perfectly fine to give a "hint" that may not be absolutely
accurate, so giving (1) is fine in such a case.  We should make a
similar analysis for the case where the user asked for 'others' and pick
an appropriate message.

And it may not be a bad idea to make this a proper advice, either given
with advice_if_enabled() or something like

	if (advice_enabled(...)) {
		if (modified requested)
			advise("did you misspell?");
		else if (others)
			advise("did you add --others by mistake?");
		else
			advise("did you forgot to add?");
	}

Of course, if you are ambitious, you can aim to make the message even
more specific to the situation by inspecting the pathspec element that
did not match, the contents of the index, and the list of the working
tree files.  That would allow you to distinguish among the 3 cases
(there may be more, though) I enumerated for the 'modified' case and
make the message a more helpful one.

Thanks.

