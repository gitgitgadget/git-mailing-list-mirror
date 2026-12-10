Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.146
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912614;
	b=joF77IB7hgKnghRqMF8mTzEAiabOHCNXq1mP7m8fzJy5tv9hLwwJ3cjs/V09aDQVbuVj
	 jkutaiYb/QD+cIUdMcku371eqCRzpUdPKlYq5biO6gpmpgvDvKla/I6IilqIgVI0KV/uo
	 i+NdZjiT5xKQwqXVaR62xdcQtFJ+A6Pg85orxeaF5csa9vxeI2Kb80tDnAModuicQQ9X+
	 98Fkhd9elwi3FPTN88Jp48x7Nir7TyE+ngdbJBISF/9EIN/COxhVTFl1RSbZh0Hp6EjXE
	 CPtZOAuSnIGbCiOku4P3C4OvyfvWA6TUbLJRN7UQoPRj8p6ckwn59xMdBF7eMVE02ew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912614;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=rdWv62Kcwp79NFwGkM+QWKEUAAlTHutCcPoy1Nj/zcA=;
	b=IhPXqqmmyjoNaclhKmn0matyHa7q7Po0GNA9bFzBkstrPZomyhGfsJ0pBY1fAqCxLHRB
	 hA2s8PPfFI2lgNvQKjOLR+o3KPZGGk9YLqwR05W4+8Oh8C+GhnlqDP4tfZTgMRkQr5ryj
	 BhNeHUAFqjJoTI5Nu/jGfr1heU4LKuqv/NYuTJXlciIx7sT1SCfKoLVdsiwFBuat7Ara5
	 KE9gBQvj4pta9dKSnYSOO5HT6cGwILyQcYIVEiIfq40zGQDdPgBoPVGy+1OMH9vJjEAq5
	 ZRokR7PfMV/NGudB9+QNtp/BHpCovzmgW7C3EHn1GLL+5nkNlIBd0cIsOhgT4+wmzJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=PmSRp1iJ;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=Lbh7f8nb;
	arc=none smtp.remote-ip=103.168.172.146
Received: from fout-a3-smtp.messagingengine.com (fout-a3-smtp.messagingengine.com [103.168.172.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45EAD606A33C
	for <git@vger.kernel.org>; Thu, 10 Dec 2026 14:23:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45EAD606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=PmSRp1iJ;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=Lbh7f8nb
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailfout.phl.internal (Postfix) with ESMTP id 84E28EC03EF
	for <git@vger.kernel.org>; Thu, 10 Dec 2026 09:23:33 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-02.internal (MEProxy); Thu, 10 Dec 2026 09:23:33 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm1; t=1796912613; x=1796999013; bh=rdWv62Kcwp
	79NFwGkM+QWKEUAAlTHutCcPoy1Nj/zcA=; b=PmSRp1iJKtf/1+ZYOcNAoCzyWm
	9oEcqiT6faKXtxPEuG5Aw0otnIuENr0WDzHX8bRGPApPbNVVN8R/tMskLtSZfefo
	CVrD84iXJd68rqvTPJCame4o5lgLwNN5yGN6VIcAINtR4GOru5Utho7vYFs2asoC
	I7sNayjmbDPg8CQXj5kJStTFyZXKHI5aRs5IrLkXRGygZVEUdocEGrtdluGhy1Lf
	zzoKQ4I40G0/0nKZpmrL13prodS7yublrjgTFrQWdy1sbbxvFXx8aekTPiKZN5IP
	hXiPsVsp+Ydj9vyf8HfZp1qGIqA0cqQQ8UuGV0w5wxWCj7m0UTdG63SRt0lQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1796912613; x=1796999013; bh=rdWv62Kcwp79NFwGkM+QWKEUAAlTHutCcPo
	y1Nj/zcA=; b=Lbh7f8nbgiGNtYkmWfEnqBGeLuhhED359I4BaEfyLydQixlBxHt
	W49h7kgLqrF8LNyzEfFskABmubNGD7MftWWJKAosC7kK7TQQhmdevEgI1yHO+8O3
	mfCHqjaIBCcfiH/0Pe4XwOMjChcgP24yt77jAgQAoaRcHEuwSNJ/ZQQFTTUUwE55
	fL9aEMolvkykiqF80DRRcWpc9mHb0rns8eM7ooLgglcQd8jeZnlrle2G6QftTwEH
	nQXy5mwQuZ4eY62AD3qj04uV5k0KyBwUFr6WADmTziiroMZ32sSK8HlASP0dRwo1
	n4zX+KJyBSK/ijPl6AkZmnJB4dV40JA3xww==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796912613; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:rUGfjQWaUSE1xVm+shHDMiQd8ctVosmt3+iEVzb8wXerJmW
	cedQaRftzOQ8+MJLlxPfVwE0cPlFEJ3B6UjIP+9QWlD/D5D3Ojzl3+vGgPiK+3Nm
	hnnV2ArNKVfoOLqfVRWblR6ktTAgZ2ZE0euL0FUbYh7CZiNgdDwvBAaDNsodJTLd
	DTgZoxBlt1oXSe2BO65yjnR+eayCN87xWuUf6hQv3wPjAZHWBfsB7sE10ECW1x+D
	Y+LSyy/t67rs22iqNaR6XJkxQaJjsrw1H0iPNUkVA0hNhjXiKE0JHOAY5UAsIDeD
	g7nEkviuDgpc8YGk1t3QqI0TdJzblL6CSuxc0xA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-disposition,content-type,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:XWufKYDi6qtiyKJ8rHv7WoeqoNObC8lyFsfqU1xQEwk=:UVvb3bR2ieYlp7B/QrUol26L82u1Ad7gQH5KyikokeA=;
X-ME-Sender: <xms:5bUaa0B4eyD3xd6cJn3eoKgHpaKB0Zp_ue0bPjWHYD1VLmUyAxAUYA>
    <xme:5bUaa8hSL_bnK3l2wKYMvhE1SnBxMQH1csQ0mQx5eQahCQjUP5ZNZ4Un0KechToMk
    EuF7frUobCk8Aj-EFfqHWWe9z8qgdOo8qSwrwjXndSACm6cv0pX1SM>
X-ME-Received: <xmr:5bUaa1PlLkt9H-zeHJOh_ih_oRCykVf3c-uDuvcbBPyoL8EvwGQ3kubPQ5PnELkB8d8AcQ>
X-ME-Proxy-Cause: dmFkZTE1ZuN/fAvLhUYeCLFQxpEPEOPevf4SrWXhM4zfPV8HnaiuhJ9+kV3mHhmN5CyhQm
    zkscLcaMBusimr05h1aH+9TaTDYrcFPW+0FRTQNlspsXElQQR8hRkavqaEXHQ88O+1yDJN
    vLBfduBshHUKtB7c9Qd2mdkcOGH4jUbq6/JqhY2mC/CJXf96jjC8HcL4kqjvUPbjnSU5y8
    30Gi8fqZX4B/jtmcyLSgxpHYqM03bzjUiGso9XJtqGVs/cySCtJZUdUrzf4T5a4LOTASaC
    0yfx5stm6/F6eYnnkHIW0VLja32RkjxIN0SezUFyeY7ykBkKfQt2sP7B6RPJ/vphaHCXEe
    5Y8yEeSlv1WEHDgrt63rz8jBP+2S0QrOzmavRCDPUmKPYlFklRRGlqb3vpZhfFwjBzRVFb
    oXis1MjgZ8PaVKw69s173QQovVmcVWThyF6g/fcNYBK0V82cxkLXA6KeIKlWaHUKB7uTms
    WfydMkyFOvZglBlHc0IyKdJJg5i6cMCoVs+j05ANGIVcXgOxSwdNiv3HK9SbaH/cmi8YSY
    Pww+LNJwj2ncGXgpUYx/YzeA0pPsoRF1eeEnrF7X+jojvyCWMkgs3SLj832mW7/OhkW9fs
    oVHW0AUM47PYAvssISDmyO/yd5Brdk8ftwdjsvgo48/Txn2x+EoSaepgVEZQ
X-ME-Proxy: <xmx:5bUaa15_Xq8OrhG8mdWzr8gS5RSa5oZ3XBTI62aGcP3bKVNRErqgBw>
    <xmx:5bUaa70sGWqq2Q6EOV555ySOUMaUEDw__2hpo0jRmL3BTCM_8zw0gQ>
    <xmx:5bUaa-bFvYza2b3C2cyL5DIIFoZimQowhFWYy3a9Y1GYBOE0KxFDUw>
    <xmx:5bUaa7CZNiwzB1SIbIPfuFV0VNqjYk725aLh2DpEno7zc7xykpdNTg>
    <xmx:5bUaazEw1F-1VY9TDQntE0KAXukAUYWeAqzBbwSKrqHsYSAKLe7X9fYx>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Thu,
 10 Dec 2026 09:23:32 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id 1afacf5d (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Thu, 10 Dec 2026 14:23:31 +0000 (UTC)
Date: Thu, 10 Dec 2026 15:23:26 +0100
From: Patrick Steinhardt <ps@pks.im>
To: "m.vanderwijden@live.de" <m.vanderwijden@live.de>
Cc: git@vger.kernel.org
Subject: Re: [BUG] upload-pack: v2 aborts on a 0002 packet from the client
Message-ID: <axq13tWbLOlAjuJp@pks.im>
References: <GV2PR08MB9208C11D56D9FAD873E2F65A91562@GV2PR08MB9208.eurprd08.prod.outlook.com>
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
Content-Disposition: inline
In-Reply-To: <GV2PR08MB9208C11D56D9FAD873E2F65A91562@GV2PR08MB9208.eurprd08.prod.outlook.com>

On Tue, Dec 08, 2026 at 11:54:21PM +0100, m.vanderwijden@live.de wrote:
> What did you do before the bug happened? 
> 
> $ printf '0002' | GIT_PROTOCOL=version=2 git upload-pack --stateless-rpc repo 
> 
> What did you expect to happen?
> die() with a clear message
> 
> What happened instead? (Actual behavior)
> BUG: serve.c:318: unexpected response end packet
> Aborted, exit 134
> 
> What's different between what you expected and what actually happened?
> 0002 should behave like all the other invalid cases

Yeah, this indeed shouldn't be a call to `BUG()`. I guess a fix could be
as simple as this, which roughly matches "remote-curl.c":

diff --git a/serve.c b/serve.c
index 1b4369fb683..f9468550ea8 100644
--- a/serve.c
+++ b/serve.c
@@ -342,7 +342,7 @@ static int process_request(struct repository *r)
 			state = PROCESS_REQUEST_DONE;
 			break;
 		case PACKET_READ_RESPONSE_END:
-			BUG("unexpected response end packet");
+			die("unexpected response end packet");
 		}
 	}

Would you maybe want to try to turn this into a patch?

Thanks for your report!

Patrick
