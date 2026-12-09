Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796833995;
	b=V5yUeFGKoTgnhDTMWo3UQkx9K0V9QZqprFM0R+lLzc+8OAPjx1teUdpPfcjgd3Xsrpia
	 Xqq/6/fWyssw9u4Inod0huIYWOMA71xk1OytXMPI3/hvlsorSgVrfVXyheZX6EpIznY6L
	 nel68qpgyILi1AF5m/LoaZM3Haft7AIkyFhDqxRDlByf+Bi0SVRBg7uM7jMMUUyAOsq7m
	 g0I2FVeI7eq7BGCV7x3lti3zsOiASIPZ8odn+Qvu2A+gCH7WiWV1wyY5lwOd/SvqatQ0y
	 3p/ZvIF/M+qjksrYk5F2s5lVNG6BSgizMBhvzeJhazOrBAOUmsWDU0ed5ZVh97ylntA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796833995;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=SVZDvJY3yanWuOSnTX7jtoSwR6OLZhYw+EocfctUykk=;
	b=qySna7F881mN8IH7H9zJ1X7SKsckwU11Q5+BCpW7n/IEhG0HmS//fKOYJkBtyNjbEhu3
	 4FZLTDKCB6OWSNsaPg4w/0HuisDRzkzuDPI31XyfPXgdLw5Kbd3hePIrHVDXJc73OBv1Y
	 zTvhrW9JaiXc5EVKD99bNTvWMwQlFJil3goNXpE3Lfek7kmho8x15pQqWAuWKVxIR33o2
	 bfBrwP1cReWxzhdlly25NNN4SCW26yb2+nUB/m/N4Cu1K5XWFDDHGBOhOnZ4I0N7DHOgc
	 5kXSUs1PSegokAyBtFWL8F+RnupOvIP9BvvdbplAbJSXG8CJibx1zG6FJz1CJPEMF+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=iWEZKVLf;
	arc=none smtp.remote-ip=109.224.244.116
Received: from mail-244116.protonmail.ch (mail-244116.protonmail.ch [109.224.244.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DDDA606A31D
	for <git@vger.kernel.org>; Wed,  9 Dec 2026 16:33:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7DDDA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=iWEZKVLf
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1796833991; x=1797093191;
	bh=SVZDvJY3yanWuOSnTX7jtoSwR6OLZhYw+EocfctUykk=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=iWEZKVLfgny05uQAl5iwo6sTBtyO3GGpymzuABhDbAZrfOzcLMuE01KR5RHsXkyf4
	 2lMtWIIpw/OWFcCDy6a8aHUBnToyakr4LFNwo9opD1g7A0Z+iQJR9LdftMZfnX8T/w
	 w3ywpMvKYIjjG3+jrU16Frd7popK85njKD/PlERBoGXZWg8t5VnuY8BZUFD1niCU5p
	 2qcnenyzzOcnsuAddMTIEZ8YMegAJIdnZkpkBc4OXATsxjRZvI7hPbg6tY+0qfvbkB
	 3xI/Z8V8n+vf9wJdpU4HmvmBSUs3NI0My4yvWWEXn/oAGX7I3A6zVsauo2eaBn01OJ
	 eeRZD0K9chkjA==
Date: Wed, 09 Dec 2026 16:33:03 +0000
To: Junio C Hamano <gitster@pobox.com>
From: ocampeau <ocampeau@proton.me>
Cc: "git@vger.kernel.org" <git@vger.kernel.org>
Subject: Re: [PATCH] receive-pack: run receive-report hook without a requested report
Message-ID: <Ng0pV--YdwmeShxyi2Yx3xlUhnc9vGUMO96EcQA722xOCxCpZ-44nPEWFBCXo5XUjCx1VhVI_NrT4PHwuR27GiXJPSWbsjAphaQLmjv0ohU=@proton.me>
In-Reply-To: <xmqq1p7rui2n.fsf@gitster.g>
References: <20261207185818.55404-1-ocampeau@proton.me> <xmqq1p7rui2n.fsf@gitster.g>
Feedback-ID: 137532455:user:proton
X-Pm-Message-ID: 3c73065ef9e3d8cff37efae4f51e18d6e11dd9bb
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
Content-Transfer-Encoding: quoted-printable

On Wednesday, December 9th, 2026 at 12:41 AM, Junio C Hamano <gitster@pobox=
.com> wrote:

> ocampeau <ocampeau@proton.me> writes:
>=20
> > git-receive-pack(1) runs the `receive-report` hook only when the
> > client requests a status report. The hook runs after reference
> > updates have been applied, so it can observe the push outcome and
> > adjust the report before it is sent to the client. When the client
> > doesn't request a report, however, the hook is skipped and cannot
> > observe that push. This is problematic for hooks that need to act
> > on every push regardless of whether the client is interested in its
> > result.
>=20
> This sounds like a typical "I am running a hosting site and I want to
> abuse existing hooks for my statistics or whatever purposes" feature.
>=20

We use the `receive-report` hook with an object storage backend, outside of=
 the local filesystem, built on the pluggable ODB work: after the refs are =
updated locally, the hook writes the objects and refs to that backend. We a=
re using this hook because it is invoked by Git at the right time for our n=
eeds: after the references were updated but before a report is sent to the =
client. That way, if writing the updated refs and objects to the object sto=
rage backend fails, we can report it to the client.

I guess a subquestion would be: is it desirable that a client can decide wh=
ich hooks to skip? It seems the `receive-report` hook is the only one that =
can be skipped based on client capabilities. I'm not sure if that was inten=
ded or not though.

> > Always run the hook after reference updates, regardless of whether the
> > client requested a status report. If no report was requested, the outpu=
t
> > is discarded.
>=20
> Oh, how wasteful and selfish ;-).
>=20
> A separate and new hook would not negatively affect folks who want to
> push with '--quiet' because they want to skip the overhead of invoking
> the receive-report hook and having to wait for its completion. =20

I think the premise here is incorrect.

In send-pack.c (latest tag to date, 2.98.0-rc0), line: 584-592
                                                                           =
                                                                           =
                                                                           =
                                   =20
  =E2=96=8E                                                                =
                                                                           =
                                                                           =
                                                                           =
    =20
  =E2=96=8E if (status_report =3D=3D 1)                                    =
                                                                           =
                                                                           =
                                                                           =
        =20
  =E2=96=8E         strbuf_addstr(&cap_buf, " report-status");             =
                                                                           =
                                                                           =
                                                                           =
    =20
  =E2=96=8E else if (status_report =3D=3D 2)                               =
                                                                           =
                                                                           =
                                                                           =
        =20
  =E2=96=8E         strbuf_addstr(&cap_buf, " report-status-v2");          =
                                                                           =
                                                                           =
                                                                           =
    =20
  =E2=96=8E ...                                                            =
                                                                           =
                                                                           =
                                                                           =
    =20
  =E2=96=8E if (quiet_supported && (args->quiet || !args->progress))       =
                                                                           =
                                                                           =
                                                                           =
    =20
  =E2=96=8E         strbuf_addstr(&cap_buf, " quiet");

Pushing with the `quiet` flag only turns off the progress output, but I hav=
en't seen where it disables running the `receive-report` hook. Please corre=
ct me if I am wrong.

> If the "always record what the push did" process is heavyweight, instead =
of
> having everybody wait, you might consider backgrounding it, but I assume
> that the hook writers can do the backgrounding themselves.

My view is that this is a concern for the git server and/or hook implemente=
r. But happy to be challenged.

> If you really have to change when and how the receive-report hook is
> called, the server operators may thank you if you give their hook a way
> to tell if it is invoked even if the caller does not need the result
> (i.e., 'push --quiet'), so that they can avoid the cost of generating a
> full report, yet still record what the push did.
>=20

Again, following from my reply above, today in the latest Git version (2.98=
.0-rc0) 'push --quiet' does not seem to disable running the `receive-report=
` hook. The hook still runs and there is no way to disable that (in default=
 Git).

The issue I want to address here is that `report-status` is a client-reques=
ted capability. While default git always advertise it, a third-party client=
 can simply omit it, which means the client effectively decides whether the=
 hook runs. That is problematic for server implementations that need the ho=
ok to run on every push, since a client can now cause it to be skipped.

What do you think?
