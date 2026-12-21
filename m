Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.146
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797838687;
	b=EfTF9f1+VEoNPjvLUJv1Ad9qiOqwIhYsujMTC6Rbp7KAGqWppsHf0LOnJY41dMvDmzs7
	 rsELRiNA4uLnvMkjAbNTzxGdswTM+Mu5r6o2VgTrL91GAJWWvaJhAb3j35umdeAwfHqNl
	 tJEy98NAk/9p9HkdDTvHTjgzoaAXaOR5hpXNcovW/Ix0gG9Xix3wC9EhQ4nFshTuseNgz
	 CFYqJ5bnNs0VNadR1oV6M2lHK4vulEt4HJSUKCmJgIXnls6Tbz3inj9DJ9vm5/tabPZga
	 jexRYnjgkXc+UnCP+t9btao1a+g5BHOG0UydG0EEtQOOkRI38ndsswM3QdwSt5eOVIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797838687;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=ZGpd8EvS5XB4+QJaUBlnsXXzPsqFRs6n5uHSqVh71hg=;
	b=nyihrZ9+Z0gjBTnTtsaS1Y01IP3QWkakJ9wjaT6m6cRU1pWp5rmApGoU2qLBjiEAgxCx
	 s+OvPtowahrOtjhXAwxFgxelWKzw/c9qmny9nS/7rVx0PIXPkWFsBR9qYS9Y/kKTjqoBM
	 GLzz0H+G2OH4vqryfGFQNJwGWf4l5AMgJ3ZMfGmjGUTAU8SVqQTPIPmOo1Z3B9WcGFQZl
	 v8Yx41VQUXT1PWa+ZHkF2bjvlmWGmZ7EwxWj8iiRuEhEk7MTCW5tTg53QlysjkcpigO0r
	 IA+IUNIvWVVOIdqwmSouBtGBj2WhtH7+4U4KUiPqvUdoddJRFd4gOAjj+fx8rq9wHxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=l3O5N6ff;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=QQNsgp3d;
	arc=none smtp.remote-ip=103.168.172.146
Received: from fout-a3-smtp.messagingengine.com (fout-a3-smtp.messagingengine.com [103.168.172.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DBE4606A31A
	for <git@vger.kernel.org>; Mon, 21 Dec 2026 07:38:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8DBE4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=l3O5N6ff;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=QQNsgp3d
Received: from phl-compute-05.internal (phl-compute-05.internal [10.202.2.45])
	by mailfout.phl.internal (Postfix) with ESMTP id D55BCEC04E9
	for <git@vger.kernel.org>; Mon, 21 Dec 2026 02:38:05 -0500 (EST)
Received: from phl-frontend-01 ([10.202.2.160])
  by phl-compute-05.internal (MEProxy); Mon, 21 Dec 2026 02:38:05 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1797838685; x=1797925085; bh=ZGpd8EvS5X
	B4+QJaUBlnsXXzPsqFRs6n5uHSqVh71hg=; b=l3O5N6ffgveu31AYDUDzU+xHLK
	LG+/9WVwMJdePaUujI8q944jTU9MvHKQMQ5w7dY8ZzqNJgXVR9SJ4IYldA5CeqN5
	ePHsglCw+/ag0rW9vG+LvAg4ZumuxuoUytCKfwi/Ws9cAzNnoRSkVqM06Rze+gyS
	9Tdrt0fsK3VURHPdwCWweWBAnOnntlEo98uSbrTWETHhfYeae7G/mctONOQSNHYG
	GtuZL7FQYQT3e04NFXSr3FVV5t59pCyIxWVKk1MRtOkrBw/eNqtMAsrj/r55hrKd
	3k8qhZ2cCM3Oz045p+sBYiXsl+T6Iq2zKS6p9mBvv9/OmsOh97OJwcQXvBMQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797838685; x=1797925085; bh=ZGpd8EvS5XB4+QJaUBlnsXXzPsqFRs6n5uH
	SqVh71hg=; b=QQNsgp3dFSj9CaEUQAmdGSR3dBvzvC5n2yVBU5EN4/ldG+iAp55
	Uh4eQWu13e550nxGwBUmRVHfknZFTLCdot0Ad3y+a1gZ5qrICy5IcV+ZhkCyznVd
	2P8H03DzgGMge4hYQOvUChk7F0gBjUlaE7iz38ZyAdXYkxLk1MELhEK5iWG+4w7j
	dfiGX5ZtQC4Iv+L4TwPryQzAUv5tdIer53nnDwsBP5oC0d4Hin/pi3lF55K8S9aL
	CBec2aL/03ziCPPhWPDkRMPeFooDdFcm14Ik+8epRhl3Gn8aABiSE5djHX+ziQPj
	jus5CtmpAiKgK7grBf4LU7bV+znHUG3UBeg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797838685; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:EfI2C7FuPgC5KjPf8NnwtlUWBPfjFlzMrUGUeXyGqJUheBW
	wNLAYovjPDOm1TAaQtmjkGq9IRUMRpl5aABpD+ZfLXUyBE9CgdGJWnYfbdFrGkxO
	dGDVauZijhPd/WjklPHwzzx+R1kisk8g2gVCGI/TeqwvXqztlfD5Z0xS1DED+LX5
	ukKrQiUKs0D3mDDzqKkz+VGrVDn9wcptsDTCSj3rZnEYVeaINz2WKZD5i0sWtTs+
	FY/QY1cFBH35V/tQ0yW+on4hVYxQCtCGhuOQD8nEdaNEaed6SDfkZMJeefaWQX25
	X+lIZ5xpduttCOqo3qoS4GeDu+7zuyorwE278pA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:HBYTISE3nBAl4pSpiXsSjK9sr3zvQwaz3uLZ6LBsM0U=:OnS4OStob5/JQUyiX7FTWE/i/lcqMfxBvnGP1tkRPoQ=;
X-ME-Sender: <xms:Xdcoa_IJ_d5uaPSEJPJ0Ol6oOOQhl7dPoXcSrLHt4OYgXyDvmxtbYg>
    <xme:XdcoayOjLd7dRYwoBa7HipEqF2-UxEjPuzxiFizvl8j78NBui9WmDPiyyR5EKCQVP
    nKpyc7P3sOIEI5jwr8US5A__BuPhsIgTp434EEyY-Qt3WjXJG7cdZA>
X-ME-Received: <xmr:Xdcoa96l0OvTp9ZctTZtdTQpnPc8grCgOc61F4Y3Yd6WqvRiYw1pAhCbnXh1oji-gcyAviQx_9WDfJx0mSMd6zfLUDqpmo1lKQ>
X-ME-Proxy-Cause: dmFkZTE+0XBC/X464vLN1dlO6syLHdNCeh//cSI6LOG/SLy/X8wHR1kJeyjiKLM5iOK0ta
    qfZFGd0sfn48VvkrSRFxcdBBH3C7qi2bYFjc9ieTv9P8rui5roIbJVVgSTyT/MGh7N06S6
    HNQSeyVc6w7Nwcprxy/k6d/MrxDu5TdULeAGxlcKB5ShRnx4IZY32TBuP0Cy5TFqp+wxyO
    ghJ0uEOtzw0B2CZWE8tn6kUbC9Nt6jkIFbBy2A94Ua5RPIKW5di3r0o1DVTB9DL01QJQXW
    RqSzfWHx1+jgD5TYlXxBXjphYxxpN1GHcppATPxxj4foHypiz2NF1XC5df6HnWDXz66qj6
    Y12cpMmddklGtY9s68RH1g6Jb7gUr1Y6zn1EjIHjeDBJU4H3R54LIvmdFOsMIvl2VvXDye
    9FvM0PkX5jyeijPBLZ5oRoho0UW31TTxkWWA/SKFMtvxs8XgnIcE7rqc6g+Nahxv4Ln/GN
    tmvy0rv2OI2fdUctogGqH/ZLfTWddB6uBfwe47Ns94gKGpNj5i4qQ/eRtRDPkkxStrO492
    7+Cr+OPX0HUEpEKH+wbHD+wqZSb//APnJMxNt8/gEUB7CELkS8p5DBdIckOIXC8LYqZTK6
    K31rG0WbdnDCm5xpHQmL+25F3J7gBNc1O8Wa1y1X14VNg60AWXbciAQQHCeg
X-ME-Proxy: <xmx:Xdcoa04xbb78wjz5VCNJTidvIRJo6eo33zZ0G_-6nIcDPFMS17cl9g>
    <xmx:Xdcoa7Gg8G4zmppu4qGCtBXKJ-gmOCRPyhVSR7fTlJAee9sGs6FFeQ>
    <xmx:Xdcoa0Vvt-5bPb_UNlQJgoDAxcXN9O__gSmZLYr8VmRS-yahEGQr6Q>
    <xmx:Xdcoa_WucV4Y04JMhojNUI3QuJuEOPbVifrC-GJTR02J3DeL2aA0ig>
    <xmx:Xdcoa1PhsCc8QOcTWeBjODhsmT3cS3qrw2wSEuVUzTiVuqRYopdUDJfJ>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 21 Dec 2026 02:38:05 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: "Sam Reis via GitGitGadget" <gitgitgadget@gmail.com>
Cc: git@vger.kernel.org,
  Derrick Stolee <stolee@gmail.com>,
  Jonathan Tan <jonathantanmy@fastmail.com>,
  Jeff King <peff@peff.net>,
  Sam Reis <sam@sam.dev>,  Sam Reis <sam@enroute.sh>
Subject: Re: [PATCH] upload-pack: acknowledge a wait-for-done request
 without haves
In-Reply-To: <pull.2375.git.1797609123818.gitgitgadget@gmail.com> (Sam Reis
	via GitGitGadget's message of "Fri, 18 Dec 2026 15:52:03 +0000")
References: <pull.2375.git.1797609123818.gitgitgadget@gmail.com>
Date: Mon, 21 Dec 2026 16:38:03 +0900
Message-ID: <xmqqcxqvf5ic.fsf@gitster.g>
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

"Sam Reis via GitGitGadget" <gitgitgadget@gmail.com> writes:

> From: Sam Reis <sam@enroute.sh>
>
> "git fetch --negotiate-only", which "git push" runs when
> push.negotiate is set, sends "wait-for-done" in every round and
> expects an "acknowledgments" section in reply. When the negotiator
> runs out of commits to offer, its last round carries no "have"
> lines. This happens, for example, when none of the negotiation tips
> share history with the server.

Hmph.  In fetch-pack.c:negotiate_using_fetch(), when add_haves() gets
NULL from negotiator->next() on the final round, it sets last_iteration
to 1 and still sends a "fetch" request carrying "wait-for-done" and zero
"have" lines, then expects an "acknowledgments" section from the server.




> upload_pack_v2() decides what to send by whether it saw any "have"
> lines, and goes straight to the packfile when it saw none. For that
> last round, the client then dies with:
>
>     fatal: expected 'acknowledgments', received 'packfile'
>
> and "git push" prints "push negotiation failed; proceeding anyway
> with push". This has been the case since "wait-for-done" was
> introduced in 9c1e657a8f (fetch: teach independent negotiation (no
> packfile), 2021-05-04).
>
> gitprotocol-v2 says that with "wait-for-done" the server waits for
> the client to say "done" before sending the packfile. Acknowledge a
> "wait-for-done" request even when it has no "have" lines. Without
> "done", the client gets "NAK" and a flush instead of a pack.
>
> Only negotiate-only fetches send "wait-for-done", so other fetches
> are unaffected.
>
> Signed-off-by: Sam Reis <sam@enroute.sh>
> ---
>     upload-pack: acknowledge a wait-for-done request without haves
>
> Published-As: https://github.com/gitgitgadget/git/releases/tag/pr-2375%2Fsrijs%2Ffix%2Fwait-for-done-without-haves-v1
> Fetch-It-Via: git fetch https://github.com/gitgitgadget/git pr-2375/srijs/fix/wait-for-done-without-haves-v1
> Pull-Request: https://github.com/gitgitgadget/git/pull/2375
>
>  t/t5702-protocol-v2.sh | 16 ++++++++++++++++
>  upload-pack.c          |  5 ++++-
>  2 files changed, 20 insertions(+), 1 deletion(-)
>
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
> +
>  test_expect_success 'file:// --negotiate-only with protocol v0' '
>  	SERVER="server" &&
>  	URI="file://$(pwd)/server" &&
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

Keeping "Request had 'have' lines, so lets ACK them." verbatim reads
oddly now that this branch also handles requests without 'have' lines,
no?

>  				state = UPLOAD_SEND_ACKS;
>  			} else {

When a "wait-for-done" request carried neither 'want's nor 'have's, it
bypassed the initial UPLOAD_DONE guard (because '.wait_for_done' was
set), skipped UPLOAD_SEND_ACKS (because '.seen_haves' was 0), and fell
through into UPLOAD_SEND_PACK to send a "packfile" section.  Routing it
to UPLOAD_SEND_ACKS handles both "wait-for-done" cases cleanly.

In upload-pack.c:process_haves_and_send_acks() and send_acks():

    if (data->done) {
            ret = 1;
    } else if (send_acks(data, &data->have_obj)) {
            packet_writer_delim(&data->writer);
            ret = 1;
    } else {
            packet_writer_flush(&data->writer);
            ret = 0;
    }

When '.done' is 0 and '.have_obj' is empty, send_acks() emits
"acknowledgments\n" followed by "NAK\n", skips the "ready" check because
'.wait_for_done' is set, and returns 0.  process_haves_and_send_acks()
then writes a flush packet and returns 0, transitioning upload_pack_v2()
to UPLOAD_DONE with no packfile sent.  If a client instead sends
"wait-for-done" together with "done" and no 'have's, '.done' is checked
first, so process_haves_and_send_acks() omits the "acknowledgments"
section and transitions directly to UPLOAD_SEND_PACK as specified by
gitprotocol-v2.

Tricky but looks correct.
