Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.17.22
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796391044;
	b=xngrstcdmOOOUMXS4Itrv0BX3Q801gnrqQdBMA20dRtEbE2Nb7ywuqsm7/yXTIH6HEqa
	 /pe6tv/E/Wc9zhoVd3SQ6Nm+ntRZtCBHXS53uQCU+N61P7uZRvvXMXLjZcxMz9fXOLIAF
	 YVRc122zcd9tAzPzLxXXJkLchsZAUvAILmSmg6+fz5ktiZkdFrNIuE+mjvSr2v71AN1Is
	 rbRffoGwSZl2dy21UdOr6C2+VcWJLGTa+9T3JVhMNxI/6ew4xTNEYIl+CwvX/Fl2hv1lE
	 sp0z08EU4hVN17xT0rbGPg2JGaqdbDYD4RAanJMKJ5Uhy7gqg0/N10bFlDBlVNvHE5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796391044;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Date:From:To:cc:Subject:In-Reply-To:
	 Message-ID:References:MIME-Version:Content-Type:X-Provags-ID:
	 X-Spam-Flag:UI-OutboundReport:Content-Transfer-Encoding;
	bh=kPLXr3t1iTX624Q+2frxSn9/z3uyhUzL/YwMzSN1TUY=;
	b=IiSnPMheb16X4Y+IY6RoZXpFRpZTPej8JrQkW7LqxsIb0XhSqjb7mNN1eGPeO80wi+Q3
	 6tNYYzpqwaZxeJIVBG3XC1lafh07CO1vwXPV/jULmHBTUiKN5xbAJV3aSVS/PK4f4yR57
	 MPjh0PBROISUaNQ5jDPw47ZpMFghGBp46+Rl7jvjG0p9g3dM/0fvPwZxWaVvkdCotDGf2
	 mOf+PoSjCBPDiXeH7DM9N9Xr23Ny+YBKjL/pD28gTbcQgqORhkzSrish6fckgOJHBAeKJ
	 WUHTmMlW8cbtO3ipl7Jeih51lKG2PajJ21k0X04pd4rY7/sEmKlw0s3XTmOoqGT6yoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmx.de;
	spf=pass smtp.mailfrom=gmx.de;
	dkim=pass header.d=gmx.de header.i=johannes.schindelin@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=VeHCGo8x;
	arc=none smtp.remote-ip=212.227.17.22
Received: from mout.gmx.net (mout.gmx.net [212.227.17.22])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAB9C606A322
	for <git@vger.kernel.org>; Fri,  4 Dec 2026 13:30:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BAB9C606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmx.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.de header.i=johannes.schindelin@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=VeHCGo8x
DKIM2-Signature:  i=1; m=1; t=1796391041;
 mf=PEpvaGFubmVzLlNjaGluZGVsaW5AZ214LmRlPg==;
 rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
 d=gmx.de;
 s=s31663417:rsa-sha256:r5OatgeWxxrGpGzLqJZnHpAHuU8n
   FUjtCxu8NvalRK098WtuuPGXop9C/AAo/N7G2JCy/weGaXDVrpgpRnDffidW9Efr9D+3emAo9EH
   IqNFnS3SdEeSB+wVAvbjULPPZecJyDVtWlYgzAv3mPVKSVUQpCnweeqOBTkX10cscF+MtG3eAsC
   DTFbBbVNeEHTaOcxVogf5o0ajVFG1U6XsEMMzbZili3uEoFhRuipYhPxBgQtAi1g9AFNhOLNCaf
   UGCRAbz9PFPwWwRkdATlVUFm81hghz8WF1KRDWaopRvntg6x1+JJsbyzQqxWhnn/52vjVuT4+iX
   L0YVMLEpkNASkA==;
Message-Instance:  m=1;
 h=sha256:
   zVgN4Q23QfuU0qH4u8cdzmHXEjLy1PIUrYK0U0Sh26M=:
   BQy3uJmJSnQgICAOVZjNBYqSTeWdglGytnmmqlBdXrU=,
  sha512:
   sdb3+epOd5QcfYXn4b7nSQU08bZ7zsNu3gpcJta1fJnMtShrEx02J0wuP63KzlgUyvAut197wKmTB4gz/aOAEw==:
   hzgH6BpDemamFvW9mOFrIK3zeIesaysuKF+8zzpRVIDr2Zb/lresiRWkTSbznfhJOQrCblphVhre2DQEypL9Fw==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.de;
	s=s31663417; t=1796391041; x=1796995841;
	i=johannes.schindelin@gmx.de;
	bh=kPLXr3t1iTX624Q+2frxSn9/z3uyhUzL/YwMzSN1TUY=;
	h=X-UI-Sender-Class:Date:From:To:cc:Subject:In-Reply-To:Message-ID:
	 References:MIME-Version:Content-Type:Content-Transfer-Encoding:cc:
	 content-transfer-encoding:content-type:date:from:message-id:
	 mime-version:reply-to:subject:to;
	b=VeHCGo8x9JmD2NnK5tYaeVCdvil8pn80sYAVp1Xo8FnMQ62MkmkEm9It/XnSKwJO
	 o9/E+in24+Rcxbsr0pw0WdASqmMG8j2goPHcvrzr+4uloG54AJHatmzLYV+GVjruO
	 1da5FLxbhptGhv8GJb1xtfJAahDJ1YXibWYT2NLyWSNcEoXFim3iqkf+KQK2I3aDR
	 Mm5ALl+xYfnPXBc2Pvw8VVrPEhe9w+Y45P97g5dLx5OpyNROpzh+8zva1SOYcjr0r
	 QYXhOX4U7ELFcvHsPz7ktU12zcTIME0GjjaJ8MMxbzehH+3/yV5mHl5gxVrlgarkV
	 kn8kICkvx3IyTMJSmg==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx105
 [212.227.17.168]) with ESMTPSA (Nemesis) id 1MG9kC-1xhEkf22gO-00AAKL; Fri, 04
 Dec 2026 14:30:41 +0100
Date: Fri, 4 Dec 2026 14:30:39 +0100 (CET)
From: Johannes Schindelin <Johannes.Schindelin@gmx.de>
To: Junio C Hamano <gitster@pobox.com>
cc: Johannes Schindelin via GitGitGadget <gitgitgadget@gmail.com>, 
    git@vger.kernel.org, Phillip Wood <phillip.wood123@gmail.com>, 
    Patrick Steinhardt <ps@pks.im>, Harald Nordgren <haraldnordgren@gmail.com>, 
    Simon Richter <Simon.Richter@hogyros.de>
Subject: Re: [PATCH v3 4/5] wrapper: add read_in_full_or_error()
In-Reply-To: <xmqqy0agv4zx.fsf@gitster.g>
Message-ID: <241dfd4d-4839-4e4a-87b0-65ffe42f7924@gmx.de>
References: <pull.2253.git.1791958171.gitgitgadget@gmail.com> <pull.2253.v3.git.1795640149.gitgitgadget@gmail.com> <d45982f1ccfcb1d945b0be32f138627fc3552b55.1795640149.git.gitgitgadget@gmail.com> <xmqqy0agv4zx.fsf@gitster.g>
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Provags-ID: V03:K1:tqVsUPCEN2Hw6tonG7+ptQhsmnKpP4oVWQlpSMiPRd+eDimLqqj
 /Val0Qy4/tx3wYq+6ZXcelYbs+cUbkNuCFhrLdb2HBiDloCQp8tASd02tQkZMfjD2tg/uMO
 fqa15IKmvesYU15mTYTsexbx4jN6ci/ambbS0SCBbb4ez9NUdWVkqyn70tlDt+djpJaaCQ/
 aZ0wIOEod7nTzZPtt96KQ==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:PGCTgTcXiL4=;IfgIuhYEsXBE1jWvVpv4CgXwRne
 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
 DF4=
Content-Transfer-Encoding: quoted-printable

Hi,

On Wed, 25 Nov 2026, Junio C Hamano wrote:

> "Johannes Schindelin via GitGitGadget" <gitgitgadget@gmail.com> writes:
>=20
> > From: Johannes Schindelin <johannes.schindelin@gmx.de>
> >
> > Callers of the `read_in_full()` function want to read all requested
> > bytes, or get an error. However, limiting the return value type to
> > `ssize_t` is insufficient, as file sizes can easily exceed that type's
> > range.
> >
> > For those callers that do not require the return value to report the
> > number of read bytes, add a new function, `read_in_full_or_error()`,
> > that returns a Boolean to indicate success or faiure.
>=20
> It returns an int to indicate success or failure (not "faiure").  It is
> moral parallel to returning a Boolean, but the polarity is reversed (0
> is success, a negative is failure, following our usual convention).

Yes. And well-spotted, I fixed the typo.

> > +static bool read_in_full_1(int fd, void *buf, size_t count, size_t *o=
ut)
> >  {
> >  	char *p =3D buf;
> > -	ssize_t total =3D 0;
> > +	size_t remaining =3D count;
> > =20
> > -	while (count > 0) {
> > -		ssize_t loaded =3D xread(fd, p, count);
> > +	while (remaining) {
> > +		ssize_t loaded =3D xread(fd, p, remaining);
> >  		if (loaded < 0)
> > -			return -1;
> > -		if (loaded =3D=3D 0)
> > -			return total;
> > -		count -=3D loaded;
> > +			return false;
> > +		if (!loaded)
> > +			break;
> > +		remaining -=3D loaded;
> >  		p +=3D loaded;
> > -		total +=3D loaded;
> >  	}
> > =20
> > -	return total;
> > +	if (out)
> > +		*out =3D count - remaining;
> > +	return true;
> > +}
>=20
> All two callers of this file-scope static helper passes &total, so this
> reporting of the total count can and should be done unconditionally.

Thank you for catching this. I don't know how that slipped through.

> Looking at the whole working tree after applying this series, all
> remaining callers of read_in_full() are small or explicitly bounded.
>=20
> The only exception is worktree.c:should_prune_worktree().
>=20
> It passes size_t len that is computed as xsize_t(st.st_size) for a .git
> gitdir file.  While gitdir files are tiny in practice, converting it to
> read_in_full_or_error() would be consistent with the other st.st_size
> conversions.

Yes. It _is_ a change in behavior because it now no longer reports a short
read, but an I/O error.

On the other hand, it simplifies the code, and that's always a good thing,
right? So I made that change.

Ciao,
Johannes
