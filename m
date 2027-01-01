Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.17.20
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798845795;
	b=NOE/HGEYeV1zvqHslcbhkeeZ37oDtu/c0h3spZ/AtYPIaJ0eLddhqES3rXKyrwtTtSmS
	 TYCCydwa+Pm0LsjRJPTT0X48fhAszbZv6C1bsXPl5U+rhcXKvdapHXoeR3yhbMVWsWXm8
	 pGWrMkBpJtIs5Z9rHSTwtBL4MiTy7T9guayIrFqYtMGjHr7OML3GnOB+C+aN7SPeixtxg
	 jwEFac7XQ9E3tPOHOB661Mq51+uI9mgJYelXtLERDGVozwG+RTqG/0TKxwc7qvtoQuNts
	 7nEfFg1NGbhsUv2JmPYON5A/QVskhIHEACDb7H7Dh3fsTB3hT6Viv5+icSBUvnEy49w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798845795;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Provags-ID:X-Spam-Flag:UI-OutboundReport:
	 Content-Transfer-Encoding;
	bh=xFOczK3aHfs6Ny6oRsa0SnaiJ2fuKUO0RIHvJmGxIL4=;
	b=zYtWZbRCK8ow2ZwMPTSt/6vKaOYY9qXLZRTManm7wmebk+tiF6K3eaIMWY9D8eQa6y27
	 DozsYQWEBQWr4hKvtXG/dizs1NzmTCtr3155bP6+VFZ3tS+HTAAQ6SGvELLJZPH9O8dWq
	 mt2/hYwd2ftunu2kjV3jQN198lxmxJySzfS9tI6rnC8tiVCr5rI5C1rK6dOAWlntSJ30F
	 raNHKmRz8nAlF/EWftZKVp9AvjmUHKKo+fq+BCVWzB0CzBHwGUKhAMoOGhle37e3n3D6r
	 69sATBwtVkIHmvMXODUFfMM3YAXAJ8mjpq+CgP0+hg5GA8ca60AtvyqpuUXnSBQIs3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmx.de;
	spf=pass smtp.mailfrom=gmx.de;
	dkim=pass header.d=gmx.de header.i=oswald.buddenhagen@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=Xencts2a;
	arc=none smtp.remote-ip=212.227.17.20
Received: from mout.gmx.net (mout.gmx.net [212.227.17.20])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90FAB606A31F
	for <git@vger.kernel.org>; Fri,  1 Jan 2027 23:23:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90FAB606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmx.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.de header.i=oswald.buddenhagen@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=Xencts2a
DKIM2-Signature:  i=1; m=1; t=1798845792;
 mf=PG9zd2FsZC5idWRkZW5oYWdlbkBnbXguZGU+;
 rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
 d=gmx.de;
 s=s31663417:rsa-sha256:dK1hutKbgtW6xg5Q88OsEIHtAYLn
   yzWIuJBaM1tpRfP8jhwPeezDoyUub/sUizUpFPPawcIUIZtzE3KYDi6tN3gc0XrTbZwxdpJVyXl
   BUBGwTXrKeeBaNP4llelzI8mz2yzOppbG2lx+I/DSdY5g1n/Oq8GOgnKlkRlmXaIEk7yFRrjGXO
   t8m9to+lfevrlJjljWKDrIwoQUstchJAnLnJJMZT3UQMiKSVb8wHijdCZ0lIHnIIdWRUauB84Vm
   gWBhQlykvDPwZw9lwF9G2ELzqOrQ83Qqf3H1VWCyrLJMeJLJMMdHX/NsuttVYNxUZ3r7yKrLOes
   UGnvIG1bzCO7NQ==;
Message-Instance:  m=1;
 h=sha256:
   x9H8hhOGM6EtlBbTmkYrltFlFzEDQWsrBRnDsJ2OnqU=:
   xFOczK3aHfs6Ny6oRsa0SnaiJ2fuKUO0RIHvJmGxIL4=,
  sha512:
   cK4KkrsRQLOPNYZl9IWR4fujBuZj3g4emi1UeEGzWfFbiPZMSp9i3iL9Keaa9tetSiY+fXpnKEtJ/DkiXICLLg==:
   sF4rcPJ4wPrti1JkJBy0YCWeISH6LyjWNXlLngIDVQljie3AcemUANvRUFhR8zaAlEmqjXVTYB8uP8ZwDGrj2Q==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.de;
	s=s31663417; t=1798845785; x=1799450585;
	i=oswald.buddenhagen@gmx.de;
	bh=xFOczK3aHfs6Ny6oRsa0SnaiJ2fuKUO0RIHvJmGxIL4=;
	h=X-UI-Sender-Class:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:In-Reply-To:Content-Transfer-Encoding:
	 cc:content-transfer-encoding:content-type:date:from:message-id:
	 mime-version:reply-to:subject:to;
	b=Xencts2aDarSEggoaYepf1EolA3Xl/outsvXoJSMYBGrl1DBQPW2fbkzvswoalEq
	 Cm/4R/NwSBOqUCNLfaQVh9qjyfzBn5nYxg/z7SfvjsdP7/QPfLJHtRDqSScWSIb/g
	 B1q/aPeV5KIJEsYaURvCRsC+qaz0tkuOlRHipnJuBJ8SYx32kJLqhfcK9NfnUcq4T
	 zzHyxnRzfI0GFviscudQakwn6tsAN37FCJLE8rGQuSPSpOAeEleMpAey723LpkupO
	 0DkKKPWcZLhrOJg8JcEO7KdvNJgxWYQU+prKBluIfVLHXZGPYeFUwYV25lY6gqm6/
	 ksXJN1yV6Dxa/S6OAw==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx104
 [212.227.17.168]) with ESMTPSA (Nemesis) id 1MTzb8-1xt9sb1Uaw-00J4hq; Sat, 02
 Jan 2027 00:23:03 +0100
Received: by ugly.fritz.box (MasqMail 1.0.0, from userid 1000)
	id 1xjlxe-NiX-00; Sat, 02 Jan 2027 00:23:02 +0100
Date: Sat, 2 Jan 2027 00:23:02 +0100
From: Oswald Buddenhagen <oswald.buddenhagen@gmx.de>
To: Jonathan Nieder <jrnieder@gmail.com>
Cc: Ian Jackson <ijackson@chiark.greenend.org.uk>,
	Nicolas Sigounis <nicolas.sigounis@gmail.com>, git@vger.kernel.org,
	Paul Gevers <elbrus@debian.org>, Jeff King <peff@peff.net>,
	Adrian Ratiu <adrian.ratiu@collabora.com>
Subject: Re: [PATCH 0/3] Re: git invokes hook scripts with SIGPIPE ignored
Message-ID: <azg1VrDEvSTfgpEe@ugly.lan>
References: <27294.41562.886194.838010@chiark.greenend.org.uk>
 <CAGaRcztnmmkuZ7_caz98vfGVVVyDUcOsEpELJyqPQu4sBVoeeQ@mail.gmail.com>
 <azfiZKc1uG1DfxMu@google.com>
 <27447.60048.603336.835346@chiark.greenend.org.uk>
 <azguoXE0xfcm2UAs@google.com>
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Disposition: inline
In-Reply-To: <azguoXE0xfcm2UAs@google.com>
X-Provags-ID: V03:K1:Rg57LBVn/3gNOfqHuagNvHMWQM6/iwITi0mxdXFDUGeciwm/Hkj
 N+ZHqFK8r88Sz1FbuWDvmBl1RheyYeWfyi4xJAk/+NdzYo1l98QCj3O1QlxwbNMOyIaWrAZ
 JY9FKiwzHH4uxDHsjk8MeGTCD9w2ZBRdw4yvfIve0AWPUU1zg2JzKrMenJZQm57qNiGqkcW
 JE3w9q4aq+BawvyvPFb8Q==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:dDL08zwmZS8=;Gdsc8FN+eZUXeV94L/ezC9A6wkM
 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
 9tQi6br1vSmo=
Content-Transfer-Encoding: quoted-printable

On Fri, Jan 01, 2027 at 11:55:20PM +0100, Jonathan Nieder wrote:
>Anyway, I've found this conversation (and especially [1]) very
>helpful: how about this?
>
https://lore.kernel.org/git/auRZNlHezwALJOD5@ugly.lan/T/#u also seems=20
pertinent.
