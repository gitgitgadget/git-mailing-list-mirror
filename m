Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.156
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797816487;
	b=ApqYVKiRNLe1FXE1vOZpfCg05oRepzspFO29miBlqgx21LlAiuU10m4w2t8b3je/qq5f
	 aYkMBCiyebHNGWRK0Rf6ixowlmdbm4Ea7rl4cRd28hJmGxiG74f9J6ax/Wv0BctlsgHEx
	 u5X6KPoUTtbBsQt4BVs4iadustMP+ZOEoBYfgi38ft8+uGUTldB6L+zg/ks+bS5n3KWf1
	 KM4O450HDwNWDxb7iNdTFrOwec3Shi4iJuqEm1z0ARSvJkku4YvKESkUIDqIBQKB+Zeqs
	 E0JZwTlbVmK2Wm5CHCgwsKMDtB9Iq5oiWlDRN3DU0Q3/kxvlrUise5/hJeEw2V+eFPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797816487;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=SxV8OTFlDH7xsewjYxPvzn1zJV1+YUIZ000qu8JLXHw=;
	b=LWZOsh+jAbBsCJAXwxUMC0GbBft2727t3L08ZvXwGZh/dHumvS9g4MzdFbEi+5BBkv3x
	 n6/TXFPlWHU51DNtgBnrpj+CRCCm92GWcZ0DPakLOMkPg/oQk/Q3nSp8T0cwlVXK5kR7i
	 q5TxRi2nWxzOHt8+lbzxKICCqYkrcM+BWdrVwE6/R6Y7rdIrq3Sd/oE2wms7436ovYuI5
	 fWdiykI6ktgopPpYMxcvCVjAP3HNWEq9CgGNO8w2BZWAl8J7mjZkG/WnZon5H7AX3qIFh
	 l9W3Ete0J+606llgOfbMD+XVZe7oFkKQ+hl+V9po+OZGY3V9hO8QRj2WwSDdotRsX5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=XuYTSQe3;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=lZgnPHVL;
	arc=none smtp.remote-ip=202.12.124.156
Received: from fhigh-b5-smtp.messagingengine.com (fhigh-b5-smtp.messagingengine.com [202.12.124.156])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E996606A31A
	for <git@vger.kernel.org>; Mon, 21 Dec 2026 01:28:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E996606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=XuYTSQe3;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=lZgnPHVL
Received: from phl-compute-08.internal (phl-compute-08.internal [10.202.2.48])
	by mailfhigh.stl.internal (Postfix) with ESMTP id 7FF907A00D0
	for <git@vger.kernel.org>; Sun, 20 Dec 2026 20:28:06 -0500 (EST)
Received: from phl-frontend-02 ([10.202.2.161])
  by phl-compute-08.internal (MEProxy); Sun, 20 Dec 2026 20:28:06 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1797816486; x=1797902886; bh=SxV8OTFlDH
	7xsewjYxPvzn1zJV1+YUIZ000qu8JLXHw=; b=XuYTSQe3EvmFv2oxzUGHk6oxcL
	5WBmJHKiFWFYby8vCV1ZBOVl07JFTZb/njtiKqQxIw7KaTVxO02gSi3SmacJxLfn
	gvXR+1gIR1K+r+R9uFKs7VZ9wJe7Jbg8z2kJ95mAdFzSI2R3Pk6uL/uJEQprLUYn
	pSqs3UIEgFwDol3itvZc8tyNGQhEeJzIfHWv9oVAyjWOYc6fTNZEDME7j+g5siHX
	/+5V0agv9YgxjCuOwHTW5bmmTIZ0JK13XolgGE+i1igXlp0KzW28zHSvqy58ce8m
	0PVmpq3xLkRCSgzvZFJUV/aKMItrwlEXMZ2N6PJcu1/RaKkq0nU3VdEypaXg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797816486; x=1797902886; bh=SxV8OTFlDH7xsewjYxPvzn1zJV1+YUIZ000
	qu8JLXHw=; b=lZgnPHVLtueK78cVxWLXuXsGsEQiOiQHk5JsKFdwn1m2trJQXa/
	dN2Y+oyXv2VbYh6YSqJq4MBsQsaz1fc98ULx10l4h0wDKYBcjEG4ZY8aITZtMsVm
	5GU1ec/tJnKtpybVemh7Q+p5uW8dYiFz4+vE54hk4ShyfRXIszN+VldDRoUx2qnm
	IYmIgHyqUaYrW20WgacFrBGSTp1feTDF6Xqv4qx4o8rFBII64UkoxGoLAOdBAX1G
	Y9gKzyYAHulLgbL5iT4y7wYCv5DyU3NiC3NueO0ceHuu6VVYDnxwu2lKPqtSomVL
	5S6fNOjXnpXQUDwmsY13izZObWZlUV5erUg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797816486; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:tJs2Xz8OwUMXNdsA/T+FwjqAzhJKYa4ktmTgOhRqZDYPtt7
	eqFq6cPQSlAcGFwWykYsj4/MXH6cM4qKFmdPICnmBOGHpkEQtE+4Viq8eEEfYKkZ
	TO9//LRliMGOsHhSos/Pa+MNfbo1VCK5JfmGQ+6VdeWBSw5vWbDsc1OFs/rdKpep
	uUuBqBUYI0gzjYElILXX3rDG4W5ppF+cd6qx8GeV1iRBClJ7BVG7Fto60x/eoJQA
	FsEy8aBgpteezwLokwhhth8JWnoUjuLQPRDlAnNkkX5O1waHKHI2FuWuKE8sdnqR
	cqKkACl5Olv0ugrcOOOC694LbFYXCCVbS07RCpA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:hy8WQinRw/rHwro+34C5y7my0Bb77f738LIkHuqRytI=:38qjhkgzvn/MjqGXl2sMGtj14rmpJgShJCPEN+t8zxc=;
X-ME-Sender: <xms:poAoa65XJp4lKDcMc5cb4MQx2F5UBkfpWpzCtGrTyiyf7Z-jbRf2Zw>
    <xme:poAoa65psOSpcEUSYgLMRfO4c_HE6GDw-Zf0z_Zp8z5fMHDRQXqCzRFc3LH1-SNsb
    2vjz8EvJcnYjyeArku1iNwZ_u77VpA6KT98quA675Q3i-qWhAhO>
X-ME-Received: <xmr:poAoa-dgYZwomki4KawdyYBvoF1z1f-5jm6crfkB6Int7BdSCPggNeIwWwWiTWXfAxKQ5mWnS0cwvMxMOzwsuscagZRbv8BEew>
X-ME-Proxy-Cause: dmFkZTGVQx6vwvO7KBNunuyd4jFijv+T3ljSHZLdzxGWuYvHb6Cpwg1yuc7wyx3AOQ9a5Y
    CYigl0KhENebBe81NFXBliOywAzXhWFsdmPDymE2XOz6nvUeL5+13QMTGUWv1J4F9VDpKl
    0IJLljTXGG5dhTKdjpuGxb5r/L0QTzycPSrEI5Pr3eR5sj5k6PSy21/Dg3KVXdLDtYxLBx
    +L03Srqx+OZVsz/zRJOB4Id8iHHFXBVgIcHcYx2zeqQHVZx1KR9L3TGkhmJqnEKnnB20vd
    X4LUn9+JfaSCnflH6qKvvA8PG0+rqoViglVnup7ZJ/j4SgMbI3GLiNpBWYnjYQw1TZn6PW
    NWI7PaIaP2YcthbJMr2L4X0R/gaHa9hC2OfN+Hlntgy3gSzdGFZpvwtlqNmeA5YAAk4KzZ
    rbVVvzB2v+Vc+WSYOM2xUnW82mp+ZZBSclpETPWFHcFN+zqk9qSUPioVpv2/NIJF/Pfr2M
    ZpeB4WFj3qkXrDbbTYnU/D1sdSbTkEf3PfB6xk0oJRshTMj2r/SgOJndlaF8dhjqgRe+qk
    KxM1Q/gya5r1r7eizeyS0n6w2dTdjZ58UhKvgMs/fQx41kTIObZvSxwPg7IKTERf1x8WIw
    JMz3HK8V/wmrLj5shLJouwNE5cf0GHLmLJMuq9Kl0L7CkE0AqRvSdjsHMwCg
X-ME-Proxy: <xmx:poAoa2DamZL9eCY3HSYLfeAPjEBh7K1ZGwNtTWtdvDFDsFjR31l6yQ>
    <xmx:poAoa59wdeNOtMf70BlcYqBjEYbNf2VxDcKkdewTqr5jKZAJIV0sOQ>
    <xmx:poAoa5IbWl9-CCkCGv-0qZntBVe9THzooZLVJj6ZIUIr8Yjllgu4Tw>
    <xmx:poAoa6j8pRxs6UB2pKyP4G5TRFhMoFigifcXRveV8ADHIcXWOV3gLw>
    <xmx:poAoa98N6VqHzSOY8yF_zaulOCjJS867Y58-kqeGoVit0-4ygFL8xlqf>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Sun,
 20 Dec 2026 20:28:05 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: "Harald Nordgren via GitGitGadget" <gitgitgadget@gmail.com>
Cc: git@vger.kernel.org,  Harald Nordgren <haraldnordgren@gmail.com>
Subject: Re: [PATCH 4/6] push: name the branch to pull from when it is not
 the upstream
In-Reply-To: <b44f4cdeaff64a5099adfc9dd325033e8c38f7b4.1791270504.git.gitgitgadget@gmail.com>
	(Harald Nordgren via GitGitGadget's message of "Tue, 06 Oct 2026
	07:08:22 +0000")
References: <pull.2437.git.git.1791270504.gitgitgadget@gmail.com>
	<b44f4cdeaff64a5099adfc9dd325033e8c38f7b4.1791270504.git.gitgitgadget@gmail.com>
Date: Mon, 21 Dec 2026 10:28:03 +0900
Message-ID: <xmqqfqvrtobg.fsf@gitster.g>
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

"Harald Nordgren via GitGitGadget" <gitgitgadget@gmail.com> writes:

> From: Harald Nordgren <haraldnordgren@gmail.com>
>
> When someone else pushed to the branch you push to, such as a topic
> branch on your fork, "git push" is rejected with a hint to run
> "git pull" first. If that branch is not your upstream, the pull merges
> the upstream and leaves the push branch diverged, so the push is
> rejected again.

Pointing users at the actual push branch instead of a bare "git pull"
that pulls from upstream is a great goal, as long as the hint is
accurate.

> @@ -295,6 +296,11 @@ static const char message_advice_pull_before_push[] =
>  	   "use 'git pull' before pushing again.\n"
>  	   "See the 'Note about fast-forwards' in 'git push --help' for details.");
>  
> +static const char message_advice_pull_from_branch_before_push[] =
> +	N_("Updates were rejected because '%s' has diverged\n"
> +	   "from your current branch. Use 'git pull %s %s'\n"
> +	   "to integrate the remote changes.");
> +

This omits the "See the 'Note about fast-forwards' in 'git push --help'
for details." sentence from message_advice_pull_before_push.  Intended?

>  static const char message_advice_checkout_pull_push[] =
>  	N_("Updates were rejected because a pushed branch tip is behind its remote\n"
>  	   "counterpart. If you want to integrate the remote changes, use 'git pull'\n"
> @@ -322,11 +328,35 @@ static const char message_advice_ref_needs_update[] =
>  	   "remote changes, use 'git pull' before pushing again.\n"
>  	   "See the 'Note about fast-forwards' in 'git push --help' for details.");
>  
> -static void advise_pull_before_push(void)
> +static void advise_pull_before_push(struct remote *push_remote)
>  {
> +	struct branch *branch = branch_get(NULL);
> +	struct remote *remote = NULL;
> +	const char *upstream = NULL;
> +	char *tracking = NULL;
> +	char *tracking_name = NULL;
> +
>  	if (!advice_enabled(ADVICE_PUSH_NON_FF_CURRENT) || !advice_enabled(ADVICE_PUSH_UPDATE_REJECTED))
>  		return;
> -	advise(_(message_advice_pull_before_push));
> +
> +	if (branch) {
> +		remote = repo_remote_for_push_tracking(the_repository,
> +						       push_remote);
> +		tracking = apply_refspecs(&remote->fetch, branch->refname);
> +		upstream = branch_get_upstream(branch, NULL);
> +	}

There is a trap here inherited from how transport_print_push_status()
sets REJECT_NON_FF_HEAD in transport.c

    if (ref->status == REF_STATUS_REJECT_NONFASTFORWARD) {
            if (head != NULL && !strcmp(head, ref->name))
                    *reject_reasons |= REJECT_NON_FF_HEAD;

In struct ref, ref->name is the remote destination ref name, while
ref->peer_ref->name is the local source ref being pushed.  Because
transport_print_push_status() only compares head against ref->name, a
rejected push of a different local branch onto the same-named remote
branch (e.g., while checked out on branch 'that', running "git push
origin this:that") still sets REJECT_NON_FF_HEAD here.

advise_pull_before_push() then looks up branch_get(NULL) (that', not
'this') and prints that origin/that has diverged "from your current
branch. Use 'git pull origin that'".  In [PATCH 5/6] and [PATCH 6/6],
this may become more serious because it turns into a
'--force-with-lease' suggestion for the current branch.
