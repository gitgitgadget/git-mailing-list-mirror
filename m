Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.72.192.78
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798584431;
	b=PmddPcVdhmFHZt8w6ZLNiciyK5O9ObKni/1q3KdXAkgzy8Or546G/104wVFH7L+AxxO6
	 VCCZ/T2Q4LA/llqcCoA/OZKeN5I1wAbXjCO+PL3HhFmdVbqbbtA0YHWrdbYJJTfigDOPO
	 rJi0QqYQSOrmWTs2PabXtM47KQZl7jJ4fJUFVRJkjFsQe8mtwJQ0KsZebcDJMSUYAOpsM
	 fLjFbvGPHq+0INB/YZvgSS1r16RQDC1hssUGENnKD4qKaakdAZnlL5GC6uOuZq8uyojon
	 PTqgMamMgSg1m9W28/M5ZNECRVnVZQFgDMd274EcTs4y77t+xrrlUKNOGL4hHrL0nBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798584431;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:
	 UI-OutboundReport;
	bh=8SMmakLwEp1SR211fUdkm71zl971wIbwRcRsTBHDQB8=;
	b=bt5WCmYjEbmRCYcSZYOqj9OeDc51tzesWqTgVgm8j18/5XRwNpVFz89a6K+L7tw5f0/i
	 jPwZ3t90wfwWA5JSvvrvssh+BJyOuQz77tLErbNlxgL1t+agWhm5DPY6BdVRyTWfxOJyo
	 5DmrNmtxY5s1Falqckpb417YzMwFOhGDoENOcDtX+3MDoQcteO2zbyqRAH+cNjXkigx2o
	 gxXXfl8jG9LUwL1fA6QFSEKytUjEmuC33s5/l+m4sjj/DCtyf5H6VEQ6i7XGOHgA9odfw
	 2Hyfk8DbgBxKUBmQJF+nFDrK2JlmFFX2Br8Hp9DrlJEbRQurlXZAf6hXKhkCOknIu8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=web.de;
	spf=pass smtp.mailfrom=web.de;
	dkim=pass header.d=web.de header.i=l.s.r@web.de header.a=rsa-sha256 header.s=s29768273 header.b=w69cWgm2;
	arc=none smtp.remote-ip=217.72.192.78
Received: from mout.web.de (mout.web.de [217.72.192.78])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 508C8606A31F
	for <git@vger.kernel.org>; Tue, 29 Dec 2026 22:47:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 508C8606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=web.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=web.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=web.de header.i=l.s.r@web.de header.a=rsa-sha256 header.s=s29768273 header.b=w69cWgm2
DKIM2-Signature:  i=1; m=1; t=1798584421;
 mf=PGwucy5yQHdlYi5kZT4=;
 rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
 d=web.de;
 s=s29768273:rsa-sha256:O+8eqdmbcWVQfER4z91wi1ynYaEb
   k6CjWoSkbg/R5WniMPGe2v+6bMyAQKm63bFzHe4Px/Nl3reGj8iqzRN3LKWRtOwZB9BaEL0leLD
   XUpG65i7Mw2oMqbDMR8LJRa5oMQg1WDNyrvkoqFuYGLfSX65JQ8rq319ECaqVbiueipdqsu/O8l
   d7WCMnmeT8jTEF/5bFmIHHLw+yVChOkugRpFqJpayf4mLeIEUQ0KzBmj+Xzjz1CQCOwtabQrVDk
   e3SKP14oP0VAY2GW/f2+o1d0WuQ84uL+KubUjVHJ8KCGX13RJBQX7GzmooVPRK6ATWWLArxnioI
   YPGeAS5p2GFajQ==;
Message-Instance:  m=1;
 h=sha256:
   6uYSmy5RJHdX0rSeROA85Q3GgRJ14knFqa57IQVubZA=:
   Jz++TXP9f6UNSCqpiib/HexFlFfNA+DHRkDi+iCSeII=,
  sha512:
   iHQWtnuTkNEamRbMxXN57GFxjxSRsx34LyCypSMEoT2lt7Zkf0NqFCZh9r4YW/4U1c1eFx7iLzBZbIMBLTkncA==:
   28aIC+v8KdpwfhFXgjSC/5U/ccz8z7mUYcGfa3w8nm2W3Zcuk8qIuXs2Pz1rhuS3fBw+9cdPfk0ENHKpzVfzkA==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=web.de;
	s=s29768273; t=1798584420; x=1799189220; i=l.s.r@web.de;
	bh=8SMmakLwEp1SR211fUdkm71zl971wIbwRcRsTBHDQB8=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:cc:content-transfer-encoding:
	 content-type:date:from:message-id:mime-version:reply-to:subject:
	 to;
	b=w69cWgm2CYDcsBrgCpeOQO+iZPrnEvSdVMMiw92dZu5w1PFtgNnFC++cSLb71EIF
	 OnIoZNx4Ik9SpGZyZm8dWLw6mlpRv1AHzrT9IiHHSR4eb/3Q+8Zsz7AFC3D5kPlsw
	 LADalpWTJzDaqhKH5NhwcCeMKy4owiId358RBZyUFvJqjMYxHhVtBeDEHEkNutSuo
	 DYmGTZOJVTqSNfvWe8pYywufY+XP7O8oNfkzwllsnpIsMuptv8+G4JRKNLKlYNSzo
	 3/pxHhmA3glCO4tpujCoeQ+wK08t5QwnLYhC1LXuTK7QyjtzSUWYqrAB77bixOIr+
	 Va0XT8e+ThwI0wG9uQ==
X-UI-Sender-Class: 814a7b36-bfc1-4dae-8640-3722d8ec6cd6
Received: from client.hidden.invalid by smtp.web.de (mrweb105
 [213.165.67.124]) with ESMTPSA (Nemesis) id 1MI3tF-1xV9q13lIt-00D2xE; Tue, 29
 Dec 2026 23:46:58 +0100
Message-ID: <c68e39ec-cfb1-477d-96b5-5dae3aacfb20@web.de>
Date: Tue, 29 Dec 2026 23:46:58 +0100
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] grep: fix matching of ^$ at end of file
To: Junio C Hamano <gitster@pobox.com>
Cc: Git List <git@vger.kernel.org>, Jeff King <peff@peff.net>,
 Johannes Schindelin <johannes.schindelin@gmx.de>,
 Olly Betts <olly@survex.com>
References: <9c4b9d44-193c-465f-8bb2-608737ba0631@web.de>
 <xmqqfqvinbqu.fsf@gitster.g> <196a6d1c-988f-4cf8-9b0d-c8e540229c36@web.de>
 <xmqqwloul04w.fsf@gitster.g>
Content-Language: en-US
From: =?UTF-8?Q?Ren=C3=A9_Scharfe?= <l.s.r@web.de>
In-Reply-To: <xmqqwloul04w.fsf@gitster.g>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:T3pjBOAGl/rJ7qQ+ZrRnbhlusYRPl6gSHPwbAHZwM9K1jtgZBY7
 77e0iFrFJGk/oVZV69ZuUAGfXKQqc5Mw+1zGwZKHxz1w8Knkfvt+Xo64REzkyUG/6b1RgRY
 Bvt8XQfC+ZpNHTvMzKdGwu274UVPOhRuwFpfvUPHB2UDI2dL2SOfrM2D6ehzPl3mvx2zSBM
 /9ZVojbbVGTfKDMufOcrg==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:Smlz7assWrY=;Z2zPBdbnB0AX0hujdxtX/MRb6hO
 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
 0Yot5rTdzor2rTv3/5sDM=

On 12/28/26 1:27 AM, Junio C Hamano wrote:
>=20
> But I am afraid that even with dl/grep-function-context-eof (which
> breaks out of that loop when '!peek_left'), this patch still leaves a
> subtle mismatch.  The additional test in the message you responded to
> may no longer fall into an infinite loop, though.
>=20
> 'peek_left' hits 0 at the final '\n' instead of one byte later.  The
> loop stops with 'peek_bol' one byte before gs->buf + gs->size.  So
> "peek_bol >=3D gs->buf + gs->size" is false, match_funcname() returns 0 =
on
> the empty range, and show_function stays 1.

Right, the patch causes the two notions of where the buffer ends in this
function, bol + left and gs->buf + gs->size, to differ.  Thanks for
noticing that issue!

> Because look_ahead() is the only one that feeds the remaining buffer
> directly to patmatch() (while end_of_line() and the main loop in
> grep_source_1() already stop before the final '\n'), would it work
> better to leave 'left' untouched in grep_source_1() and adjust
> look_ahead() instead, I have to wonder?  That way, two invariants that
> the loop that peeks for trailing-whitespace for -W do not have to be
> broken (namely, end_of_line() leaves left >=3D 1 before a final '\n', an=
d
> left aligns with gs->buf + gs->size).

It would avoid the dependency on c11430e9031 (grep: avoid hanging on
trailing whitespace with -W, 2026-12-19) as well as the issue above.

Ren=C3=A9

