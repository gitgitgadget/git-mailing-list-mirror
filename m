Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.15.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796390627;
	b=cQyQjr9pBB7nrNJXuzgUD5QWB3Rt+No0a6irIGduuKbIKIxEVfWO25b7PqUED7of80vt
	 XLMYy36xBmaseZqx1Cn2kiqq2NdA04124ZQLYkrA12HgWkeQyucx3xIsl2nmxm7JKFgnS
	 0C7RorUz3DFb6jjpOgkwEBhUtMUKDf43Spe8v+vQiA50Q0kPxprqTAei01ZEfcF5xMwXb
	 zue/6q3N9DPVxMdPv4Vwvk46tVIb2HpNlGDR+EvwS1rck6mOEyu/gRfY2tw+n+XUoQE0c
	 qJ53s6mUrTSo7iPi98X7rJOykTSBQpwAaDMQ1MB75fkau3wnAnrtHS6bYp6I6q8mdhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796390627;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Date:From:To:cc:Subject:In-Reply-To:
	 Message-ID:References:MIME-Version:Content-Type:X-Provags-ID:
	 X-Spam-Flag:UI-OutboundReport:Content-Transfer-Encoding;
	bh=vykw+M4kdZklXN0ZmX6JJJspDvW34MOOUAVMYNt7xXo=;
	b=uGodUjatwbaVXLCizmmp2tzMs/hVXT50Z+1mRX3bvngnWMK4QVNRwhmZNChkUqlOph+t
	 q3E7IdnP6k6cTo4dQ5fzRTbpF5LOMai7FoZ6ZDs1Bvzk3rQnqkRKEeWicmo7gg/IQdY8j
	 NHPkRAo4y83KPobwLhAVAZ1FXIhNstAEvpBXCtb0RKBbzH4QLidj/AwNJEHP0CtuHbH4G
	 BRDSqwYVG9o6LKVHlzVZzofl0txYLcEcICLYeLJ4JIseVKLwzGac2KNQIC0v+NJOHz27s
	 VtsOGTE1V0BcM48Fa5hX6Db8vRHIyWFHGC8Q+xYz9MRExopp0U6VirVxZuv6Oct7srA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmx.de;
	spf=pass smtp.mailfrom=gmx.de;
	dkim=pass header.d=gmx.de header.i=johannes.schindelin@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=cx7OxFMo;
	arc=none smtp.remote-ip=212.227.15.18
Received: from mout.gmx.net (mout.gmx.net [212.227.15.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DA79606A322
	for <git@vger.kernel.org>; Fri,  4 Dec 2026 13:23:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5DA79606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmx.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.de header.i=johannes.schindelin@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=cx7OxFMo
DKIM2-Signature:  i=1; m=1; t=1796390624;
 mf=PEpvaGFubmVzLlNjaGluZGVsaW5AZ214LmRlPg==;
 rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
 d=gmx.de;
 s=s31663417:rsa-sha256:Hec6BIMm24S911FzHBWlr+3Ymti/
   4e7xbMnzCQybpo5YpBqzt07d/0upruWiXiw4OWDM8p3ZoKMBrB4qTmlHcz+xte7F9UQmx+/E+Q9
   U7FM4yr1CKCk/wxOyVTBuUuv8dI633H2R/S94PSaAqWwuOCDV8zOFzanZMy7OJkshuq6cYs/edY
   jHtJA98WVIt1zh8CXeiKqOzFnzVam8WOpawf2i+FMRlb78vNBiqSex5SivfmujBU2anj9OiXn1d
   OlRy6f4254uLULsPH97QysmrAHF9aZIGdNz6EgP6Lyf8QHYYebgzud09IVHpvEC3wUfOVJVfr3Y
   TDWdevTwCrBshA==;
Message-Instance:  m=1;
 h=sha256:
   KDv9XCRQuxq1E3r0daOYj9xCdgkyhX8FZmd8UUaBlxU=:
   vykw+M4kdZklXN0ZmX6JJJspDvW34MOOUAVMYNt7xXo=,
  sha512:
   DeQuiu+oqMKWOZjhaUn0aDutT63cQbE/4LKutrjWhZLFnqA79tJKf+8gvahgStagW0e8kE467HSiTyyJSsSTdQ==:
   DtanvDsShRV9qZ74FiuRTIIcda2nNeK64vCUXsAHl86tkAP4rMk55n0LSYb/FoFm2l9qDNDKYpNQKZkxlcWjuQ==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.de;
	s=s31663417; t=1796390621; x=1796995421;
	i=johannes.schindelin@gmx.de;
	bh=vykw+M4kdZklXN0ZmX6JJJspDvW34MOOUAVMYNt7xXo=;
	h=X-UI-Sender-Class:Date:From:To:cc:Subject:In-Reply-To:Message-ID:
	 References:MIME-Version:Content-Type:Content-Transfer-Encoding:cc:
	 content-transfer-encoding:content-type:date:from:message-id:
	 mime-version:reply-to:subject:to;
	b=cx7OxFMo6fo3MGFnmwNpYmeFYiYLKVdx0VM+BMI6F9M62/M97LSoYJgT/QPwyB/B
	 TIssNsUJHV0qqsIlV8mJWITcJ6aIMlD5B1OEowsVhQMyblmO+CpHbUjsbu2Rwn5Ym
	 kfslEWb/wSlAjCyB62eLifgBWrFznZ7tX/kTRV9e0jIHhlX2iHXYOshr57oaxpCK+
	 dlf60JeMWPu7eGPnQbe2b5Y23n/QoBdRbqSg3qtcGmbNEpwMZSCj/47fEuEBWvWpq
	 h/OkDU2Li01uaEu8/ncNcOWgU7PAkKo+uHRFXj9TrWko7d44uSbKGHGpHjFD1mSf0
	 IGBzWDmebDqld19nlw==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx004
 [212.227.17.190]) with ESMTPSA (Nemesis) id 1N7R1T-1yY6pV3mcX-00vhI5; Fri, 04
 Dec 2026 14:23:40 +0100
Date: Fri, 4 Dec 2026 14:23:39 +0100 (CET)
From: Johannes Schindelin <Johannes.Schindelin@gmx.de>
To: phillip.wood@dunelm.org.uk
cc: Junio C Hamano <gitster@pobox.com>, 
    Johannes Schindelin via GitGitGadget <gitgitgadget@gmail.com>, 
    git@vger.kernel.org, Patrick Steinhardt <ps@pks.im>, 
    Harald Nordgren <haraldnordgren@gmail.com>, 
    Simon Richter <Simon.Richter@hogyros.de>
Subject: Re: [PATCH v3 3/5] wrapper: avoid byte-count overflow in
 write_in_full()
In-Reply-To: <88b50b11-6eb1-47a0-b5d6-9183d977e871@gmail.com>
Message-ID: <323faa54-2fb4-64f0-aaa7-292a3c00024e@gmx.de>
References: <pull.2253.git.1791958171.gitgitgadget@gmail.com> <pull.2253.v3.git.1795640149.gitgitgadget@gmail.com> <f38c7e71337632f2e86ef5716e90c776c491b762.1795640149.git.gitgitgadget@gmail.com> <xmqq33sowk11.fsf@gitster.g>
 <88b50b11-6eb1-47a0-b5d6-9183d977e871@gmail.com>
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
X-Provags-ID: V03:K1:Ikf5yNNqe5fyot73Gv7AVYZ3CXYvdSpitfQW4BROuRxo2EGUT/8
 UuntIKKRNUqz/BBQiVpUdetvtfqTCeWL2766o2bgzZjZHzvfcB4ERnrBVLfrtVskNqqKh6M
 /JLrneA6qBhn5OUY/f7bkV4BLCj4hn2QTZfmj8LzeN57o0KHZkXAj5WLT35LN0u4nEfOoZ2
 pvbpr0KYxuX5cdos3XRVg==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:Do7A7ytDZac=;0wG1vDxsCv0ccpAhyg3LL2z7TgU
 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
 Qxw=
Content-Transfer-Encoding: quoted-printable

Hi,

On Thu, 26 Nov 2026, Phillip Wood wrote:

> On 25/11/2026 23:47, Junio C Hamano wrote:
> > "Johannes Schindelin via GitGitGadget" <gitgitgadget@gmail.com> writes=
:
> >=20
> > > From: Johannes Schindelin <johannes.schindelin@gmx.de>
> > >
> > > Accumulating the output count in `write_in_full()` can overflow beca=
use
> > > it counts via a `ssize_t` variable which can overflow for valid `siz=
e_t`
> > > sizes passed as input.
> > >
> > > Since this function either completes the requested count or fails,
> > > callers already know how many bytes were written on success. Let's j=
ust
> > > return status instead, so the total transfer size need not fit in
> > > `ssize_t`.
> >=20
> > This is a great simplification.
>=20
> Yes, it's a much nicer api
>=20
> > I didn't check what is *not* touched by the patch, trusting your LLM d=
id
> > the heavylifting for you ;-).
> When I reviewed the last round, I grepped for '=3D *write_in_full' and '=
return
> write_in_full'. This round fixes all the issues I found with that.

Yes, I also grepped for `write_in_full` and didn't spot anything else to
address.

Ciao,
Johannes
