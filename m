Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.17.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796393289;
	b=TrO5B0KoUgpZ/NLeJ9JQNbuoqz0T0mA/U3n2hC+2iVgcJXwJAkcWI1kOO0EIAEfU9yoW
	 kOnzJeRJFvMW+MvcGnijEtLxI5z0DT30ylsj68L7t01Hvnxi/tBYkBqOechBkIKethxA0
	 tHKxG0ImSmAGD2dTh5REiYMdVIoP/EUjA0PXVi1I/ZBjNvwh3CiokE+09lyFisUw1e0hU
	 dOYUZ1bM5ExQQL53vhn6nSX75PrSH1Imai+tAExpsI+uspM8oqaC6GIFewenqusdX1/RC
	 XgNapqq4XI9yvYjHWaBRhXDZb7J5k8dfq222uVB2DOgqjzued1wlUKmcCdYpqGacvow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796393289;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Date:From:To:cc:Subject:In-Reply-To:
	 Message-ID:References:MIME-Version:Content-Type:X-Provags-ID:
	 X-Spam-Flag:UI-OutboundReport:Content-Transfer-Encoding;
	bh=R7nwv95xdClkArapxXdQWAY8SB0MlAVJuKaazPQZD20=;
	b=UXqRgplP0dMIVjY3k8vvHBLlQfNDUlxrUwiMuc/ZkOuE6CljaAVgQ9ZHH6SQoxi7lFfp
	 x2EEPLl8Ri/68ddfcHK5osEXIGQyJcO6byGavhlFN0xG2IqqWRJTV7yFqfadRFx0+kjUz
	 kewNGOAUEV6pA8w2K8yNLTh5BZCBSJw1/CMyUxWOdMr3LuQH1mRsFVKis/y0hzHHJbeHk
	 iVkvVRwBbnj58ZYeXgvvGed9wcB1xtVQCys/wsJbW+ZFaXzT0tiX5JdF2sDs+fO7S+W8v
	 DSvymlbEa55B/emnxHYfYA7nTLx0WtHzE97KRzJc4k7sl6M2yvL5Dppecu1/MSOcKGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmx.de;
	spf=pass smtp.mailfrom=gmx.de;
	dkim=pass header.d=gmx.de header.i=johannes.schindelin@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=EZpE8DNu;
	arc=none smtp.remote-ip=212.227.17.21
Received: from mout.gmx.net (mout.gmx.net [212.227.17.21])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8F7C606A686
	for <git@vger.kernel.org>; Fri,  4 Dec 2026 14:08:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8F7C606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmx.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.de header.i=johannes.schindelin@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=EZpE8DNu
DKIM2-Signature:  i=1; m=1; t=1796393285;
 mf=PEpvaGFubmVzLlNjaGluZGVsaW5AZ214LmRlPg==;
 rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
 d=gmx.de;
 s=s31663417:rsa-sha256:VHYZqN9fBmkZX/0yjxKduGBIZM45
   zL6hT2l3jeL2d0eSAPsATWgDiEWTVPecjQfXzfgFNskyvw/aZ+zqlenu4hcCmWgztjmqbqMeZvg
   8Z0ACguoV77L8Z7+FpIzd83SmY47fFarMLNAV5h7e5soDpYXov2CpL+7jxlbxzL7CwG5n78YGhG
   n2cLQcYj7kJ+FoiLnW/j5EotuGx/k7YQmsNyfOywZXjM/qGMUZfIRPFF8H3QtuJMfJwy5PEklhx
   0g+cPr64qSnG64EBQpAgqfDQYTxVMDOTCKbVoNKIShgB8Ki9RK2GnUmTTGeSATa94cyt/g5XylE
   ZnmNWBr+rs29WQ==;
Message-Instance:  m=1;
 h=sha256:
   qiztW33fVdA6pTOIovIvQeiuSKzWQ8CTqygLvcNM+3E=:
   h3PqI8v4MJdRSILLfitIJ371LnPgQD6OG3lvWA5nnq0=,
  sha512:
   kRq1LPnRUog4eLqN2uDegYEuNnAT9kjs7myESbd/k9Ok4V0g3kudtFgFJy/uJ4MvFsi0isHkPd5X001rE3dTtA==:
   rYQwNvzkUGBo4F+9PkqGGzgaFvsZKa01I9fW1kSkCERFbFmEAp+9w91APATfoQs8h64pNXEjt2Klee9qGkvSKA==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.de;
	s=s31663417; t=1796393282; x=1796998082;
	i=johannes.schindelin@gmx.de;
	bh=R7nwv95xdClkArapxXdQWAY8SB0MlAVJuKaazPQZD20=;
	h=X-UI-Sender-Class:Date:From:To:cc:Subject:In-Reply-To:Message-ID:
	 References:MIME-Version:Content-Type:Content-Transfer-Encoding:cc:
	 content-transfer-encoding:content-type:date:from:message-id:
	 mime-version:reply-to:subject:to;
	b=EZpE8DNu2lwOuGqdvHKPxalYulgnXstKadPid2UBHds5WkQQDzP6j2rVKUuASjze
	 g67WMO2/6v8MWvO8MBDrNP7+TKvSCngVVP2Np9ZHDcTdJhG70DdFQ+/oNJA0RBLIL
	 wvLfnsRJ2TcOswkhAIon77RAFveRz3QaxJOCR/TJh9Bk7IPmR3bYr95/40gjC45Nc
	 66NNsi8TO5WZYW88SW1mpnyreJct5uXbfOVVSpFBHmjl9vUaUvqWRQka6LGkPsHBZ
	 +cag7kvlwBtm6iGXLOdWyNTkSBbxNqa7O1oYLxnZVXkef4dk+YTW2HQutiAZQyiH9
	 pEt+GV5K+v9Y2+tD3g==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx105
 [212.227.17.168]) with ESMTPSA (Nemesis) id 1MAOJP-1xkEXJ2295-00EHRi; Fri, 04
 Dec 2026 15:08:02 +0100
Date: Fri, 4 Dec 2026 15:08:00 +0100 (CET)
From: Johannes Schindelin <Johannes.Schindelin@gmx.de>
To: Junio C Hamano <gitster@pobox.com>
cc: Johannes Schindelin via GitGitGadget <gitgitgadget@gmail.com>, 
    git@vger.kernel.org, Phillip Wood <phillip.wood123@gmail.com>, 
    Patrick Steinhardt <ps@pks.im>, Harald Nordgren <haraldnordgren@gmail.com>, 
    Simon Richter <Simon.Richter@hogyros.de>
Subject: Re: [PATCH v3 5/5] date: avoid overflow in approxidate relative-time
 multiplication
In-Reply-To: <xmqqpkvsy374.fsf@gitster.g>
Message-ID: <404ce4bd-4afb-1aa2-1df4-58093da03149@gmx.de>
References: <pull.2253.git.1791958171.gitgitgadget@gmail.com> <pull.2253.v3.git.1795640149.gitgitgadget@gmail.com> <23ec6cf8f08ec63efe7b868d78745940e8475ed6.1795640149.git.gitgitgadget@gmail.com> <xmqqpkvsy374.fsf@gitster.g>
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
X-Provags-ID: V03:K1:JwTDadA68QQ2tezR5pUJbomarAUhXoZ18Xywn4H8LU69M7g15w3
 8gtRe0hDXUD+tlUutEUGW5+l+OkUkBbFUX2f1p9FJri8jfq56lSr4MGjoluQa/ShUwLsz1g
 xQ+ngufz7zVAlxWE/2d+/wLMO0J8ir6Lppq/6rWzqtNleZynB72v08oUji36NnwV7fCp5gD
 L7UJIokPSlmRyR3k1nnzw==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:I1LKyQ+mFAs=;l1FvAUkG2GaNtzvagB/+rYx8QlY
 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
 pS1q03XJoTQ59jt
Content-Transfer-Encoding: quoted-printable

Hi Junio,

On Wed, 25 Nov 2026, Junio C Hamano wrote:

> "Johannes Schindelin via GitGitGadget" <gitgitgadget@gmail.com> writes:
>=20
> > diff --git a/date.c b/date.c
> > index c50f45d310..3cbfe20b37 100644
> > --- a/date.c
> > +++ b/date.c
> > @@ -1307,7 +1307,14 @@ static const char *approxidate_alpha(const char=
 *date, struct tm *tm, struct tm
> >  	while (tl->type) {
> >  		size_t len =3D strlen(tl->type);
> >  		if (match_string(date, tl->type) >=3D len-1) {
> > -			update_tm(tm, now, tl->length * *num);
> > +			uintmax_t length =3D tl->length, num_t =3D *num, seconds;
> > +
> > +			if (unsigned_mult_overflows(length, num_t))
> > +				return NULL;
> > +			seconds =3D length * num_t;
> > +			if (date_overflows(seconds))
> > +				return NULL;
> > +			update_tm(tm, now, (time_t)seconds);
> >  			*num =3D 0;
> >  			*touched =3D 1;
> >  			return end;
>=20
> This looks pedanticly paranoid ;-)

It does, but rightfully so: That `*num` is user-specified input.

> Doesn't a similar issue exist, however, immediately after this tl->type
> loop, where we handle weekday names?
>=20
> 	for (i =3D 0; i < 7; i++) {
> 		int match =3D match_string(date, weekday_names[i]);
> 		if (match >=3D 3) {
> 			int diff, n =3D *num -1;
> 			*num =3D 0;
>=20
> 			diff =3D tm->tm_wday - i;
> 			if (diff <=3D 0)
> 				n++;
> 			diff +=3D 7*n;
>=20
> 			update_tm(tm, now, diff * 24 * 60 * 60);
> 			*touched =3D 1;
> 			return end;
> 		}
> 	}
>=20
> Like "40000 Mondays" gives *num =3D=3D 40000, diff becomes 280000,
> multiplied by 86000 would exceed 24 billion, overflowing 32-bit signed
> int.  I guess you can use the same uintmax_t overflow check used in the
> previous block?

You're absolutely right! And as a consequence, this part is now also
pedantically paranoid.

:-P

Ciao,
Johannes
