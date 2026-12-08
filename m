Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=149.28.215.223
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796739904;
	b=cY2naz/NHPf8mm98sb+lpCQ9nwwq86CEFUoogDb1ijNIKhXDz+G0q52xVpxsKzhCJrNE
	 919heM1kz/VOzSkb6lpW8Uqw9Ps/aF11lieVfPUrTU+j49krJJp9c82XyGKIeVgyRUo3L
	 zsPUU99F6yGdqVvPfsR6htQho5yKb2IKwhokUaMrpshcaemZVmx3OJfzpPaiNrYKLmGjc
	 f6TxHFKhkMkRsbYULS9/OLqVjrjdAXZ989V/bv7qn+DmhZo/APlQBPhFJD9pcqksBec+w
	 VsIigbmg5QprhHgDiIWNVj4VMMgH+PgZmKsHTefc/n9bHqZy7CEP4LBCqkVxnBkO9uQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796739904;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:CFBL-Feedback-ID:
	 CFBL-Address:X-Forward-Email-ID:X-Forward-Email-Sender:
	 X-Forward-Email-Version:X-Forward-Email-Website:X-Complaints-To:
	 X-Report-Abuse:X-Report-Abuse-To:Content-Type:Mime-Version:Subject:
	 From:In-Reply-To:Date:Cc:Content-Transfer-Encoding:Message-Id:
	 References:To:X-Mailer;
	bh=cabk2wQfAirjH59c9M4X0567RUSv/mVSPA4Lci9cNig=;
	b=4SbGgCdp2kK2SmQVq5lL9vbF8KgLR94H/rphn/8dxbbRWoxdsRgR6ejzPjgOo3MO7F2k
	 C3zZ/13qj6fRbSFDX0sm7Qh/c+d9I+vYlkTIH4gxCvJ+7EWIBdvLEIFUF6Z/bl/GfL7ii
	 m72xKdX9SMDKcwwYwN6u0I28PzsoZgdOq+lbgzLYslxEdxQsX77iYQSBoi5VugROFeU4W
	 IoGv42h7mZBbj/x4iK6lvV74mLwx1l4pk3Hnz+giXuJXd8S+OSvVl0r1BbKXA/rQqjh3D
	 IYgWRrLSISICrK2ZPF0uKCo8yfKUvBAAsiGDu4kuNJnganUWuqehWqKxEUH5VqNMHtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pfeifer-mail.de;
	spf=pass smtp.mailfrom=fe-bounces.pfeifer-mail.de;
	dkim=pass header.d=pfeifer-mail.de header.i=@pfeifer-mail.de header.a=rsa-sha256 header.s=fe-ee63e92792 header.b=ako7UJ0X;
	dkim=pass header.d=forwardemail.net header.i=@forwardemail.net header.a=rsa-sha256 header.s=default header.b=NfdNWFzc;
	arc=none smtp.remote-ip=149.28.215.223
Received: from smtp.forwardemail.net (smtp.forwardemail.net [149.28.215.223])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 260C5606A31D
	for <git@vger.kernel.org>; Tue,  8 Dec 2026 14:25:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 260C5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pfeifer-mail.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fe-bounces.pfeifer-mail.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=pfeifer-mail.de header.i=@pfeifer-mail.de header.a=rsa-sha256 header.s=fe-ee63e92792 header.b=ako7UJ0X;
	dkim=pass (1024-bit key, unprotected) header.d=forwardemail.net header.i=@forwardemail.net header.a=rsa-sha256 header.s=default header.b=NfdNWFzc
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pfeifer-mail.de;
 h=To: References: Message-Id: Content-Transfer-Encoding: Cc: Date:
 In-Reply-To: From: Subject: Mime-Version: Content-Type: CFBL-Address:
 CFBL-Feedback-ID; q=dns/txt; s=fe-ee63e92792; t=1796739903;
 bh=cabk2wQfAirjH59c9M4X0567RUSv/mVSPA4Lci9cNig=;
 b=ako7UJ0XpyujJhgBrroHFyavAbJ6b87fWGF/1m419bQ7now9QP3wxgabhCqelcoEvd6f2DrTc
 PMBfZdcM/OgpI7hmcZtFiNQTJBG5tg98iRwHuu0hbzvP6279MoqSjqiq/3Fe+OQ7H5kdj1l5mwU
 /OQorVoJ+YeQfY8UpElMGc4=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=forwardemail.net;
 h=To: References: Message-Id: Content-Transfer-Encoding: Cc: Date:
 In-Reply-To: From: Subject: Mime-Version: Content-Type: CFBL-Address:
 CFBL-Feedback-ID; q=dns/txt; s=default; t=1796739903;
 bh=cabk2wQfAirjH59c9M4X0567RUSv/mVSPA4Lci9cNig=;
 b=NfdNWFzcR2KcB8PFz0SKHXHQw7mXxGoJJFXwl8FZVBmleMuR7VDdJv2OUvRHYCikGpLEfsYOX
 n9aDKlt639owrIzpUWSaySmreRQcAZ0feYURjUkCw7uD7XVgY4JFosVIBU0fX8bhVGszQEYWqc5
 F1EEcYKOZNbl3VJM7Uoq5kI=
CFBL-Feedback-ID: 6b18133b983c9954439644a1:0079e330f5471f3296412ef313e02d1f
CFBL-Address: abuse@forwardemail.net; report=arf
X-Forward-Email-ID: 6b18133b983c9954439644a1
X-Forward-Email-Sender: rfc822; daniel@pfeifer-mail.de,
 smtp.forwardemail.net, 149.28.215.223
X-Forward-Email-Version: 2.19.49
X-Forward-Email-Website: https://forwardemail.net
X-Complaints-To: abuse@forwardemail.net
X-Report-Abuse: abuse@forwardemail.net
X-Report-Abuse-To: abuse@forwardemail.net
Content-Type: text/plain;
	charset=us-ascii
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Re: [PATCH] transport-helper: negotiate dry-run before list
From: Daniel Pfeifer <daniel@pfeifer-mail.de>
In-Reply-To: <axfGZenOi_zmwj_2@pks.im>
Date: Tue, 8 Dec 2026 15:24:45 +0100
Cc: git@vger.kernel.org,
 Jiang Xin <zhiyou.jx@alibaba-inc.com>,
 =?utf-8?B?w4Z2YXIgQXJuZmrDtnLDsCBCamFybWFzb24=?= <avarab@gmail.com>,
 Frantisek Hrbata <frantisek@hrbata.com>,
 Junio C Hamano <gitster@pobox.com>,
 Josh Steadmon <steadmon@google.com>
Content-Transfer-Encoding: quoted-printable
Message-Id: <E9123FC2-1D50-4211-8EA6-486E55DE4A68@pfeifer-mail.de>
References: <20261205102246.47182-1-daniel@pfeifer-mail.de>
 <axfGZenOi_zmwj_2@pks.im>
To: Patrick Steinhardt <ps@pks.im>
X-Mailer: Apple Mail (2.3901.200.71.1.16)


> On 8 Dec 2026, at 09:57, Patrick Steinhardt <ps@pks.im> wrote:

Thanks for the review!

> So that makes me question whether this really is the right design
> choice. Being less ambiguous might be good, but I guess your goal is =
to
> have no ambiguity at all.

Indeed. I had not considered the cases where the client decides not to =
proceed with the push after listing refs.

> Would it be better for example to introduce a "push-done" capability
> that gets written to the helper at the end of the operation, =
regardless
> of whether we actually performed a push or not?

I like this approach. It would also provide a natural point for the =
helper to perform operations that should happen once per push rather =
than once per batch of ref updates.

Should the helper be expected to respond to "push-done"? In my use case, =
publishing the repository state may itself fail, and I would like that =
failure to be reflected in the exit status of git push.

We should probably also consider partially successful pushes, where some =
refs have been updated and others have been rejected. In this case, =
publishing the resulting repository state would still be desirable.

I'll investigate this approach. I'll also expand the commit message and =
incorporate the tests into t5801.=
