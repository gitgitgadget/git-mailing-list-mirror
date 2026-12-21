Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.144
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797857261;
	b=CdjPn3nevdXF9fJtpNuvLp6HfaBM/VQ45HF6XyBGKA3CuAv6iKwS4IG0RfA3ZtkZFcdm
	 cPGXYdMcbJt68qwpSlcL087KxTIVJqHc+wOJuH0AOi374+QdRaD09P074HIuXLliCbYdW
	 FYNn9ICqPeWc7OOqcce2HBLHx3JJwRptdoB/neScyzDhGa5zqUEwcSPINie9V5xE3s3ne
	 eIQbb4HhDFb0RTtQOCDJ6kyuqA+GydZEtgejppFxPRMU+r1sju/h7sVQ/JxcJdJ7y40mn
	 tcuhW8JrEFMDf2OuMP9IuhnFHTlJqfRi6wYZfZnfh2jHQMrjgpJ04QHi0jjXyB68LKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797857261;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=CfHSUon7rzlpYcm3D1ZGyvcEO6iHZHGrKJR+kgRuJt0=;
	b=THb9Sm8epbcVD7dyCYDyd1QgMGIJ6Ao1QV+nYRN4I6z5yo2MrQsptqu6xSVV9g262xju
	 80zypw05ge2uTdMT6zEA6EtTYwc93luuw7B3xpn0xbMRZ03MDpCxNu57cM9tstLTf9iyN
	 Ngpk52BJS77iEEqpjO1m6mwW5IRsYJi4KpexZKoQ2rCh4Eh/IRMxK9D0ALa8DU+4oGs2M
	 Cbv+V87ph4yMRarsgr8+xQxoo5TrhfLBC1n49tCwlWznezcoQlOyLQXiGPF2zWVkm8ZHO
	 28mutzqp6ro5xxDpmEvUeX0ypK3hI6//PXCzeaSjz9O567WnFUtm8RTLaBBofKy1VTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=DwkFCcEc;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b="nQkkY2b/";
	arc=none smtp.remote-ip=202.12.124.144
Received: from fout-b1-smtp.messagingengine.com (fout-b1-smtp.messagingengine.com [202.12.124.144])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B5C7606A31A
	for <git@vger.kernel.org>; Mon, 21 Dec 2026 12:47:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B5C7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=DwkFCcEc;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=nQkkY2b/
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfout.stl.internal (Postfix) with ESMTP id A339E1D00144
	for <git@vger.kernel.org>; Mon, 21 Dec 2026 07:47:40 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-04.internal (MEProxy); Mon, 21 Dec 2026 07:47:40 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm1; t=1797857260; x=1797943660; bh=CfHSUon7rz
	lpYcm3D1ZGyvcEO6iHZHGrKJR+kgRuJt0=; b=DwkFCcEcaoBB7GYXNvUGkORLhW
	/+igRVcpZI+brqpPZ8lh/pIV+R98GWWTYWx0emb7Cr9z9z1hive8unvJSFvfJJrB
	+aVvZ96m/YTI4JhqI0SSKbrHH+fweapQQj/qXtZ8Kqf8ZQ+6KrdFPBcHiFx/UuBZ
	KLmjcJiUr+xdz6mXl1ke8mi+Gw/g6NEc0cq6ngsufNsEesqMavcpUHSBlPbaxNlX
	1vhN2jFUsOloJ+L5mo06N+PX7WXTTHWWfJo/bDM4qxVEGSYxlcr0Br0POWPajw9r
	e7ofNNCJMwYDoiKWggsYKxe2jnMdr8Y68QqmvYcNU643fFloYwcfvjFQEp6w==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797857260; x=1797943660; bh=CfHSUon7rzlpYcm3D1ZGyvcEO6iHZHGrKJR
	+kgRuJt0=; b=nQkkY2b/+MZRPxHf9SU6JNhVzdXs8psi6u59W0Qzb7T+dXGjHQp
	Qgrol7CmbxuYllKkC542Nub4NyRpBMaTtCeyj12egD84TCQwZAIT9vkhLnWtlG0+
	VUy+Pn25SuuoIOZd8riflpA2d1lWxis0Jr/+VNp7TL022PWsgr13+no9EtADta/G
	sroIG5VjW5pieJ96uLWSp0XGGYuFcpJ6wv4nyGqvADll7U/KbSg93RQP0nNy6o4W
	NLDdPY0toXxvxnzgrUmT8vVJDdJGelIxlRVUiVOK3Qj16yw0QdA1T60Kr2mYPxSp
	MmnsZ/NAoGJRblPGqxLAfkfmH2adMqZ6q4w==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797857260; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:Tw8e/kIsa8mKzXHHkkLgQEzzkev4Qgfml+A3Wb+jNvLTx3U
	R4lyX2zP2RS5wAbSoqftTL9+Y+aLIZ205LoJLKlfKRDs+eF/STMkO6OGKOx2h7oQ
	qFi4sScHLIRtpMvo3R1d4arUlpcFVG22aYp6He99T/HrVy5bix52tzXhlIiIhGDj
	c/BnRg4d737cNKqip+7z5VCvLL1Lc3M8CqZaXjCmmG0hAfgkJ1R9HTHzog/mLolv
	jm/U7T6qAqAhM/AhtO6mJhtCPAu1fhg7VSGUQD049GcImhCapoNc/KL0aRFlfXvk
	nUS5LVH5PDPj7TDLDujwWiG4n1Y2En4hU4Jo71g==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-disposition,content-type,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:Qp/wxiPN40wYh0vK2AYNtA7Lj70Sw3r3tIeFpFmiNTI=:T+PNcZADIheTQAu8re+pGTkqO/PvqICpV6r3iXVHWiA=;
X-ME-Sender: <xms:7B8pa9U48-eL0qkhmjXmslZAA8r5F6xjEOn4-l-Z1CptK48xAM-6OQ>
    <xme:7B8pa7JsPk0HmFkFR2l1KQp0TbsOgrXfo-cnjukENIvit2eblSaCDNP2EVFlaA0sD
    dHvZhEnRXipx3QowkRpxZxCDh8MVdpl8va-7TA5vSzSuCYaL3QnyQ>
X-ME-Received: <xmr:7B8pa_2hAxjwv55HYPQ6NbFEUfaLLGwFHH4sO-SRpE_ppmsbkZThjA>
X-ME-Proxy-Cause: dmFkZTFwb2GCghRivIeZA94BjVumLGSIxEwrp97jrNq2kW6ImN1Q7ZE7H1MHtolByd9gFZ
    seBFtENTqGhtA0k4j8YP3AjMDoZWseCjo3a5SPTYAovYjh5sozNCS/X9yk2e1u/Jp841Ed
    VXUMxVI4zGseiVw40QbqMGNorvJ8OSiElRXxae0mAe6gjF7IrlKfArA1QWKuii1OQfmQw7
    R/oW19vzC7IyLE5C2ssgYxbRHoYsQyi5a2YigClm2tsacGspcWIagGn1LPV23SyCGKUd4n
    +yLt7pVfCuXpWm6gybtMBKVPHm03LYHAvvFrlEeEJ3JoCG5aLskByo3snXswbuXloPP6E+
    n8guXtD+lYYi05VTylG8t/ACBTLTdY3fj3ZkaCyADI7nqIhXrngZtsy4OY1WcPLSTZ2T5t
    VbBoFUNE/nJbAb1g7SphMfsO0z8EWUsnG0FWlHevk4p4RddCMoVbtw98dtX183BKf/ZoQu
    bqFnti0KQIlsqt3UhbH9Y9SVxLC8m8GihAjipYXSH/8+AerZoBr1DCJgz+g3Efbpoy8CVm
    3b0W1dETOlgeao2JB9Yc6th1ZcUNFlqcWLA3y39Lq0ef4b6LWVphFnj0/nOGfc7Vtk+kPj
    857P1EmLgjXT7B2KJfJCXTQCJ7k7kA1KrpDombYoM0iHac+Dgl/5cPkSfTww
X-ME-Proxy: <xmx:7B8pax4bBoCjqIFRexP0BMJIEfqnB23HQdN40XwHPMxu7GHfG1B7wA>
    <xmx:7B8pa4_f61Qts6DZ5l1q6YLuwCD-rqC75qUBl4m0g35_vuH9E3XNzQ>
    <xmx:7B8pa4UF96DF6zxBlUKX1PdgIXEPxNkv_2pNfqKj4mH-afIgA_ZfCw>
    <xmx:7B8pa7rSJ3MylUc3kpGTOHnFhjtuMPMEVxqWdfXRFsJ7TD8EOoYwww>
    <xmx:7B8pa5GyjiDc_sF0tJf7l48nFfouIFcMM6cqRLgS9tYmmQZ5vX8-_cGa>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 21 Dec 2026 07:47:38 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id 12bab8cd (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Mon, 21 Dec 2026 12:47:37 +0000 (UTC)
Date: Mon, 21 Dec 2026 13:47:34 +0100
From: Patrick Steinhardt <ps@pks.im>
To: Sam Reis via GitGitGadget <gitgitgadget@gmail.com>
Cc: git@vger.kernel.org, Derrick Stolee <stolee@gmail.com>,
	Jonathan Tan <jonathantanmy@fastmail.com>,
	Jeff King <peff@peff.net>, Sam Reis <sam@sam.dev>,
	Sam Reis <sam@enroute.sh>
Subject: Re: [PATCH] upload-pack: acknowledge a wait-for-done request without
 haves
Message-ID: <aykf5vyuKiZv8H2T@pks.im>
References: <pull.2375.git.1797609123818.gitgitgadget@gmail.com>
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
In-Reply-To: <pull.2375.git.1797609123818.gitgitgadget@gmail.com>

On Fri, Dec 18, 2026 at 03:52:03PM +0000, Sam Reis via GitGitGadget wrote:
> From: Sam Reis <sam@enroute.sh>

Nice to see you on the mailing list! :)

> "git fetch --negotiate-only", which "git push" runs when
> push.negotiate is set, sends "wait-for-done" in every round and
> expects an "acknowledgments" section in reply. When the negotiator
> runs out of commits to offer, its last round carries no "have"
> lines. This happens, for example, when none of the negotiation tips
> share history with the server.

Huh. So we send no "haves", but do send a "wait-for-done"...

> upload_pack_v2() decides what to send by whether it saw any "have"
> lines, and goes straight to the packfile when it saw none. For that
> last round, the client then dies with:
> 
>     fatal: expected 'acknowledgments', received 'packfile'

... and then `upload_pack_v2()` would jump immediately into writing the
packfile because it didn't spot a "have" line? That sounds fishy indeed.
As our docs say:

    wait-for-done
	Indicates to the server that it should never send "ready", but
	should wait for the client to say "done" before sending the
	packfile.

So replying with the pack is just plain broken.

> and "git push" prints "push negotiation failed; proceeding anyway
> with push". This has been the case since "wait-for-done" was
> introduced in 9c1e657a8f (fetch: teach independent negotiation (no
> packfile), 2021-05-04).
> 
> gitprotocol-v2 says that with "wait-for-done" the server waits for
> the client to say "done" before sending the packfile. Acknowledge a
> "wait-for-done" request even when it has no "have" lines. Without
> "done", the client gets "NAK" and a flush instead of a pack.

It's of course a funny request as we cannot really do anything. But I
agree that it's much better to honor the weird request than to break the
protocol.

But of course this raises the question whether we should also fix the
client-side to not send "wait-for-done" in the first place. All it does
is to add another roundtrip, and fixing the client may help in case they
have to interact with an older server that doesn't yet have the fix.

> diff --git a/t/t5702-protocol-v2.sh b/t/t5702-protocol-v2.sh
> index e5e73eb407..c24b19d6ca 100755
> --- a/t/t5702-protocol-v2.sh
> +++ b/t/t5702-protocol-v2.sh
> @@ -912,6 +912,22 @@ test_expect_success 'file:// --negotiate-only' '
>  	test_grep "$COMMON" out
>  '
>  
> +test_expect_success 'file:// --negotiate-only with no common commits' '
> +	SERVER="server" &&
> +	URI="file://$(pwd)/server" &&
> +
> +	setup_negotiate_only "$SERVER" "$URI" &&
> +	git -C client switch --orphan lone &&
> +	test_commit -C client unrelated &&
> +
> +	git -c protocol.version=2 -C client fetch \
> +		--no-tags \
> +		--negotiate-only \
> +		--negotiation-restrict=$(git -C client rev-parse HEAD) \
> +		origin >out &&
> +	test_must_be_empty out
> +'

The test is a tiny bit weird as the setup explicitly creates two
repositories with shared history, only to then restrict the client
repository to not announce that shared history. I think the test would
have been easier to reason about if we simply created two completely
separate repositories that share no history at all.

> diff --git a/upload-pack.c b/upload-pack.c
> index 11a8073f11..6f0a7e301e 100644
> --- a/upload-pack.c
> +++ b/upload-pack.c
> @@ -1816,9 +1816,12 @@ int upload_pack_v2(struct repository *r, struct packet_reader *request)
>  				 * they didn't want anything.
>  				 */
>  				state = UPLOAD_DONE;
> -			} else if (data.seen_haves) {
> +			} else if (data.seen_haves || data.wait_for_done) {
>  				/*
>  				 * Request had 'have' lines, so lets ACK them.
> +				 * With "wait-for-done", acknowledge even an
> +				 * empty list: the client may have run out of
> +				 * 'have's, and expects no pack before "done".
>  				 */
>  				state = UPLOAD_SEND_ACKS;
>  			} else {

Makes sense. We'd then later on call `process_haves_and_send_acks()`,
which calls `send_acks()`, and that function writes:

  acknowledgements
  NAK

Because we have no ACKs. It returns 0, so we write another flush packet
in `process_haves_and_send_acks()` and go to `UPLOAD_DONE` in
`upload_pack_v2()`. This means that we're then ready to process the next
request.

So the fix looks good to me, thanks!

Patrick
