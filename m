Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.157
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796873885;
	b=oWpGcQTxDRy5kkFfEuKtD7WznRkLkC0JmPCmUpPU5raKPJDyzTY08gHgY0XG1ZYYmGG9
	 Cl1IWpnqGhYVTlI65DyoUwy9sc4rk6CTUKBOjiAtxdtJUQPAPdr4fz+Mv43GIemRZuHZW
	 83wxNYNevpqwrQ32mhlPJrxwCN3xYMwKq1VOothwwXhmfEPtBtxtXQKvDQbEeWdWbh5kv
	 y+KO56lM+csZXxT4dJgAbDQm45Z1u/8Kd7KQDVrihTN8Qf4/fLbQjHUK9ryMDx/iMcBLN
	 FF7uyaXDdHGTLb0ysycfejw7Vi33NrKM/EY41Ox5JeLM5Bkcs9MrPBYnovgNVKLPStw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796873885;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=Ds8bDdvVTWMgCPJyqB5wMmwR1Wi8gopXEHvX5j50GRU=;
	b=29cDvLKad2JJ7hqyDBay9EE6ggn6HiLg4OEcn0cDATkI6VR40Pvo5dRM9DB86edQbGo0
	 wna9+HtWJx7wwyNNkLfkvLx6P5pWh5X3WI0xvSASC5XoIttS2ZidsqrR61/m6m4GU1PPl
	 PdcCemkwzM16ef5LVFxGvYvKdgol8J5AoZ+wE3JJ03Wf2z0RsFAMDaN2hWRypbR54WpXx
	 xl3TH/JS3TIJeBPKTdzJz8DY3X4hyvnY4yYn1aKLWa7cY5i9ASeOVLhU0vrwJLrWTQEcW
	 7837vQjkmZviyFn0JJbtf/a+Io2ghDQOnYRrj/k7uRq2ZwPVPNxE1IsMn/bORlGrdqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=bQtapsqK;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b="DZkfKLO/";
	arc=none smtp.remote-ip=202.12.124.157
Received: from fhigh-b6-smtp.messagingengine.com (fhigh-b6-smtp.messagingengine.com [202.12.124.157])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA6EF606A31A
	for <git@vger.kernel.org>; Thu, 10 Dec 2026 03:38:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA6EF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=bQtapsqK;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=DZkfKLO/
Received: from phl-compute-12.internal (phl-compute-12.internal [10.202.2.52])
	by mailfhigh.stl.internal (Postfix) with ESMTP id 165DF7A01B2
	for <git@vger.kernel.org>; Wed,  9 Dec 2026 22:38:04 -0500 (EST)
Received: from phl-frontend-02 ([10.202.2.161])
  by phl-compute-12.internal (MEProxy); Wed, 09 Dec 2026 22:38:04 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1796873883; x=1796960283; bh=Ds8bDdvVTW
	MgCPJyqB5wMmwR1Wi8gopXEHvX5j50GRU=; b=bQtapsqKb5DvPSxZv8XxOzh5X7
	E7i/y8AOs799j4HN03tB3tohINRixl9e/NCg85c35Y+PU5kR7GKrdgqfeZM1jw3+
	NjkgQkmBqjdcwbqfRArk3iF0NSHhrk1oWYIHpR6FvAvIxVOXFscCjIcj/91JFfHi
	Uh1i28Eb1nZrmcNSjXT4InDzsjpIsUDctKVT3jdwK6NdJ0EBxc8krxBPthhzc9Qu
	fqMO8GRfurMwRBrbokrcdZLUAW/FpdUhrJYNwUDta7A/ymtlZgU0d47Xyt9eRUR9
	iafg3hQ0Lz8Bbli+QJYKX2V/EjDv03wFXbFGcmoGSt0/HXYNLqpOEJ6OG5Rw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1796873883; x=1796960283; bh=Ds8bDdvVTWMgCPJyqB5wMmwR1Wi8gopXEHv
	X5j50GRU=; b=DZkfKLO/9cEMsQMfkAUqJ+YtxUsebw6baI9ElMSwZQda8hhYJBF
	Lx6xUZ57y+1REyuXvSnKEGKvktM8r7lOa9N2TI1otYe7Kn1OQSarwMar3NE+MwCw
	5t16v+hYZKrineC7wPMxnk2kTxKZbeSC3Xwh2vxcSNAPsIFdzKuJiaXdu50HmWPj
	HzTk6ifu04S+PxflQwldEryxEsCpFaIGya7E904eXUcW2nDQkOVwMA3tv2U5Aofg
	RDDUOv1a3YiNCPDt05gsPaFKj1aHcu7IHAfv1JYjl9ndiTb9h1FUaW74YUa25XP0
	tBdpbD8WUfE3ArHfU0Xt6G8sY5Ry7HowHnw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796873883; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:XlzAd/i8uGlLvK6GqtwVTjazqmt7MU+dCKfYxCCsRj9pXoM
	fM/EHLNfPDYKEd9L1B8wbKGesIRHNanJP9JDC01TWhMx7sL9UXYjQdZopz0bgBUR
	d2hk7EnBymnJNYEwACb+PQwCrtG7Z36YN0dBlAl8iVRVl8ELezDP+91ME0s1JdPH
	B8NvBnQJWRsygisT267xy/5qqZs19H8Cyu1KldkD5ArMWimvejwY9X9foh4xQDk7
	ZUXluZlQh+jtbCIuweUr4uTmYK/0W7IIukrvAYvfIoV97hCTu+Ep0WnVsYeHhxML
	56iLqU9Pl/6GSFS/s0oKHP1aA8t6KznvZBCv1Hw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:Wv5w8n4UiDnZn3USngaFvPVPcp74MIqu9gJnY2sz+e4=:KJ2ngfBHv+uae+jIrThxFHVSF6jQ91l8C/nClC66Z/k=;
X-ME-Sender: <xms:mx4aa4OdTN6J5plhzKqOmZRnIadagJwoD55wVOSBJa8VoFN3Fevv-Q>
    <xme:mx4aa1-DFa49RTiNvu3P1HneK1BlHeGZzv6DOiSrGki_BMYjQ_-q875sd-DeIuwpy
    X_Z8yUU1IKat4kueSgjl92VWp9l_2OhbGPAZw59rEqESiiGhXWgpFa0>
X-ME-Received: <xmr:mx4aa0RXrl5s4EvpuNJ5GfHI4YVP79XYqA0N_m3g-AQIlcOvcA1rQ2ci9CT3Lmiezn4zJHE45fOvlEbZTmGP0Eh-lKkCL_03r-mM>
X-ME-Proxy-Cause: dmFkZTFOKCtoM17a2BghG1bWrmutbZ99Cnoi0C0fZfGj8Z0NkUF/WRljznWjIA7EbhkmCN
    Kj9JeSrMbYDz12IRbjsVn9J951icmH5mWZYC4Qo08jVCgQsI1NYJ6r/Yivmyeni4Sh0m7O
    Ur9xM7/tHiFyO0obPS/GB0g7Xl9Rzd7jqdMiOuo+tWwuCVnj2nc7g5lb9sKHKVjaRH364d
    Qq/S6KW4GEWkmbJ2ZccHzX5Gq/3QeYZhkFa8vBZRtYXmU8/5Xc6bdO0i21WvzBUWMBNflp
    mDDL97rIiZhbOZHjP71CGQUZk5cTI6qNqCY70Nbe2kwYi+7vjnuDOqBlgfGqGSoaFZo6Jz
    9n1UkptN8zRLkH2Vd90vg6OagxjScjat5IwELUPP3ZAhYNKGEtnmtoIJ8W1MP7bctaMNpt
    Fr6CaDW3SP1gVP2GNjtAN3A5sg/d8rKnUIVTdqosKIcfKn0mATkiA9M+LJUNIz1NukQm3a
    W0DTT2u8biyiJvkd818e0WCuBQXlqd2JPLDGc6GnjeHy9sIxWRiN4DXL4cagTJJ8xu+iwL
    hy/37QtB9fQVkrsAJlAxkk1Oa7PFM9/1ocgJbioPL8KlR+gkoUf+Cchnr93ZVFL17sYw6o
    xef4ogRyaxWnsu2XUSgYZKPhcFoLWXO4SBUxFtgnq/v+978EyhwezlK6AJ7w
X-ME-Proxy: <xmx:mx4aa_lNcjbb2HjW3cFOtqepUnMn9Ay084jQHjm3Z2sDv62I1FInLQ>
    <xmx:mx4aa8Qehl0l1HUqZoGWXggKsBPSQvecdAIm5YMriXaXQcS0oYoM7g>
    <xmx:mx4aa1N_BfUFBl8Omn43U9weGKqzaVXcQP000y2tOyy0bjc1lMZAKQ>
    <xmx:mx4aa9XbKiafZ5aGgYOBstDX03rEiPMmx_UgdSR7-DchtpjWhQOe1Q>
    <xmx:mx4aa3y6KZhIUq2nuXsvgQoIhqdGnce9LJs-okzYetEWVs7PA3MrTfVO>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 9 Dec 2026 22:38:02 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: Patrick Steinhardt <ps@pks.im>
Cc: Aman Ganapathy <amanganapathy@gmail.com>,  git@vger.kernel.org
Subject: Re: [PATCH v3 3/3] refs/files: sync symbolic refs to disk
In-Reply-To: <axkb5ZJj1UyCJZ8j@pks.im> (Patrick Steinhardt's message of "Wed,
	9 Dec 2026 10:14:13 +0100")
References: <20261207050325.23756-1-amanganapathy@gmail.com>
	<20261207180319.75257-1-amanganapathy@gmail.com>
	<20261207180319.75257-4-amanganapathy@gmail.com>
	<axemx0cfoErGhqNV@pks.im> <xmqqwlpjulk3.fsf@gitster.g>
	<axkb5ZJj1UyCJZ8j@pks.im>
Date: Thu, 10 Dec 2026 12:38:01 +0900
Message-ID: <xmqqa4mdoleu.fsf@gitster.g>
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

>> Yup, either is fine, but when you have a type that is everybody familiar
>> with like FILE, it is more likely to be understandable by readers.  Even
>> if they are not yet familiar with our own API, they would have heard of
>> <stdio.h>.
>
> Right. The counterargument is that `get_lock_file_fd()` performs
> additional safety checks that ensure that we hold things correctly. But
> it's trivially obvious here that this is the case, so that check does
> not buy us much.

Correct.

Sometimes a tempfile/lockfile has a valid fd without a valid fp, and it
is safer to use get_lock_file_fd() in certain cases.  But we are
explicitly working with a FILE * pointer in this code path, so that
consideration does not apply here.

Thanks.
