Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.144
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796960642;
	b=kawX7iXTtAk9BJJ+47kj6lKbkPDdo3Rfy3ickBFcKNdg0aQsAsoPXLuVvuaOQWHSERhb
	 oiTaKHhSm8DUOgJgwvOJDjVgIlRDm95lpqIjchnrR5eykvLcJpap8vMwSOQvt/LRL+KTE
	 0gmy5eg08Sd9TpXQyTnN+7ZA3VN8GCbAS70k9o4s6xzpXhgN+xXkSovxRlV9LIlsuvAmO
	 ongOlxAGcgzyrstgj5pOgZWGVhfKzhlxMWIbVXuCJrKZh0UTCYIt31+yT3JK8Y1oe93gQ
	 5OTsHghlLG7XdhqwJIdhnPSiA1TkkoynH483JzORRbCGJ3vIUzd5i6ti1PWd289pWYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796960642;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=FxF73PwP4eZQdMAEI8bZpJGjBYq+j92sk53+K5UKroQ=;
	b=0diXZeg/RSQllNEwmH5SMZvZUlpJD48bFGo8thW7QO2NjShEIxJtNwDPqt9kyEMWbzvx
	 NN83YvWpqAZ1Bu3srVFEdNDBsgL0WiTeKPHjfxlquxpBlvVR0r429RQRJ5mIS8LugVU7R
	 9XHAbGjoEVZi8FaHYTqEKcg94Z6K2eRoARb6irPrNu25d/+zAcm4u7AM/gIHMCGUyRzSC
	 n82cXiWxVKhgY1LstEpbczHhsXNbLZ1WV5SarbCF3ANreATkBO4R2rO+eBom0krjmmIqD
	 CByE8HmTW2rkJhV2RGmt5SpfyzKarn1gYNLME+i7Pudt7WF3MosP4k79usZ/H2GWI+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=HqgFLQ8A;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=ybx36Wou;
	arc=none smtp.remote-ip=103.168.172.144
Received: from fout-a1-smtp.messagingengine.com (fout-a1-smtp.messagingengine.com [103.168.172.144])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3F67606A31A
	for <git@vger.kernel.org>; Fri, 11 Dec 2026 03:44:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3F67606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=HqgFLQ8A;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=ybx36Wou
Received: from phl-compute-01.internal (phl-compute-01.internal [10.202.2.41])
	by mailfout.phl.internal (Postfix) with ESMTP id D3ED3EC2B1B
	for <git@vger.kernel.org>; Thu, 10 Dec 2026 22:44:00 -0500 (EST)
Received: from phl-frontend-02 ([10.202.2.161])
  by phl-compute-01.internal (MEProxy); Thu, 10 Dec 2026 22:44:00 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1796960640; x=1797047040; bh=FxF73PwP4e
	ZQdMAEI8bZpJGjBYq+j92sk53+K5UKroQ=; b=HqgFLQ8AjZisMSpR6/zSgB4hv9
	DqxSZSzXIHKhIDfy33bS9S7+vCNfg4UpGGWHkoeMaWU7yLrrWt2snLH5+sxTDD+o
	ldDO/eGzhMJwMPI89qXH+DYiKosED4r2TF5hLE9Iv7FU/NxcEtTWQY8UxJXS3HMX
	d1V6s/sA6Kqgoll6d5gtHMKySOCMG/EOn0CJKTbTDjRrXnNubNiMKjpNYr2efIOD
	DOjjl2rg9J5Dq4Oqbq8skopOFDZp4khaZnZOc5N0eEERN2kNxD2yYbN546MV0J80
	8cgOSt1eZRF3Z0Kt7nvjb4EJrp2Ea+et2XKnqL1/KIgKfm9RHbs0H2fCzlMQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1796960640; x=1797047040; bh=FxF73PwP4eZQdMAEI8bZpJGjBYq+j92sk53
	+K5UKroQ=; b=ybx36WouDAqw8XKfOPjP2745UgjbA3zbyuoBeD0hgW2GrA4DbmX
	8+Qw2zETsUas9iFbJkRcbgCmA1ILUSctugdJCV1fV0YDlXNS3RC2bTFJoSCRBbak
	0HAzNfw5BqGWhigh4CYwx78HUj2BN86wT+oJzTyyFioscNWNtKp+9ANdH2rNvG9P
	xA3WblcLX8ZbrZnEcwhT+Or/ETereaHSDitMPbSJ6UkTg4ZWK/PhJHlHpMhPyFWj
	2a5r9+m3PhgcTOJ0yOBnOupSEpOUkkkNHNABGtOWu9ufBpGZRvMSxxy8Xnll36Pe
	VTya7kVFMo77YkvY69hJG/Emrwu4i8i1xdQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796960640; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:iyRXgn9uyga+JY5midzjQgsBEZq80239SvVNozSIr83QUhR
	h207LHUG/i2SULVIrKYJrGfSThkXsoSbIV4DtrAZaiDbRCGnDNzIS7H7iIPew9AL
	Z+YBGagxI8T2hYEWY00jvmmGYN+qshyUwoUEd997otZnbjFD4sN5jFh2nPH8HNvk
	1F/bQpr5SGi7dJO8xckgZYkJOxUuCu3K5iiyr4G/g8eQvxkm0tjlzV5/DHnZf+1z
	IQKEXlolUJQTykV4Ak3Yapyk+9UhjabNJs1msX/+JK0tPi97unx6A7LC+/PB/44k
	qyarY1HrpqxFFNs/3zDyo7RzR04nmiAU1fSIapQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:oAYNAKy/YkyLjeX8qHsonjUtZLvGi9aniUs9rNoR48g=:Z0wwRAdpFdS0sEVaf+/EQjbcDCUClMz5Hxjk4U63YaQ=;
X-ME-Sender: <xms:gHEba6Cb_ekPqqOqcHiA3xvQYb8ijXhaJDHfyIDtyxEZbcYju2IB8w>
    <xme:gHEba7jDexWdeA9bkVPfxwmSKq4WF70pgwPsDwK9V51FJ1FNw6rOwmSaJ4VKD_2Ha
    0r9usMyy2oCzoTQSXvqIYtcCJ9NtzHCnc0G4ID1d1sUH8k89aSBVvw>
X-ME-Received: <xmr:gHEbaymzE8OD1VkVZslx5x625DDbbtYG80w4f4Yp3cJNjmJvN0Xf-U8H8LkcLsNUJpyVaAILm_h260UnMAmg42Ih4wyrG4LtHPvu>
X-ME-Proxy-Cause: dmFkZTE6l36JCY6t4wV3ErTn/Y4Jt8J0QIWG/f5pqQVvWhdHhx/leup9KhoY5eBCoo2MOT
    M6vgwCqWGaP7q4UUE84C77P3IX7hQoQPl1Xmn93eH6omMcUx5k2k+Of+QKiqo2g3V3IQ+/
    kq809vE3zohs0BxDlTlTsS/W0Qhu4qknLzWEPdkTMuNL95gV95yCLVVXOym7/TemRMXL6K
    lZbPoJSovebMiylwv5BmpEbSxsSlbM6exSRpruAAd+IhHIlWwrDGnzv/F3y4JaLhDrboTi
    WjTJCscaRzF7NWRuwh8qGez5X17kasffqCGwcDmwZL18R6I2bJx3YxMbAgRghzx52aItod
    CC/wMso9f+NhDR7zSnh32eCaaDIawBV4TATZkIWwdLeXUovXpr/3txGXrQt9lWq8Vl6WiQ
    gL0oe6bpxP3GA9kqmL8FwiI7iU70hUyC2wFhYQWec8TyuTHZPmE6fc5Pu+BoijWeM4cKwP
    Nc5yQmWOYjswQwAVN835A5XEH7IUiVURCt8t98fiGainxNT2WvS5/24N6YnNllUVv+K0hx
    HROE+Q6DeBajWbp2Ln/NkK++WCrfJ9SxlkiaAFibOmuAzzj/J8uT++3Wea5U/PpATl7IWq
    xpb/FF3O0fyGuDz778ixmqp07m+ZwKDGXG/0Ghas86fWRu4196KsXnmaRGTg
X-ME-Proxy: <xmx:gHEba3osRlOoLhl3mN9SXIqKuIMobfCmtcMAjn7oa-6BWfCTrv8Tlg>
    <xmx:gHEba7HBj_pCJZyqC3EK1N2iitjBwXfZ_PMZoYPbPC7O1ETSCXPb_w>
    <xmx:gHEbazzM_DKnJ8mx-36hWGrr__fDbxu-47JUrurJtcX8-lgj2vFU3A>
    <xmx:gHEbawrxW6xx4l4LU_p-9gBFWzt2GmKdZovYtSMHz0tiVvFI_v8EAg>
    <xmx:gHEba6EGXvmxrRWorIV7kVuydiWzmVWU331vigFRXCRST0c7UB_bCi7t>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Thu,
 10 Dec 2026 22:44:00 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: nams1570 <amanganapathy@gmail.com>
Cc: git@vger.kernel.org,  ps@pks.im
Subject: Re: [PATCH 4/5] revision: report errors from reading a single reflog
In-Reply-To: <20261209182341.50308-5-amanganapathy@gmail.com> (nams's message
	of "Wed, 9 Dec 2026 10:23:40 -0800")
References: <20261209182341.50308-1-amanganapathy@gmail.com>
	<20261209182341.50308-5-amanganapathy@gmail.com>
Date: Fri, 11 Dec 2026 12:43:59 +0900
Message-ID: <xmqqld5wfpmo.fsf@gitster.g>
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

nams1570 <amanganapathy@gmail.com> writes:

> Return the result, so that add_reflogs_to_pending() stops and reports
> the error like it does when listing the reflogs fails. A reflog can
> also go away after it was listed, for example when its branch is
> deleted while "git gc" runs. There's nothing to keep in that case, so
> only treat the failure as an error if the reflog still exists, and say
> which reflog it was.

Ignoring a reflog that disappeared between listing and reading makes
sense.  Doen't checking refs_reflog_exists() afterwards end up hiding
real read errors in both ref backends, though?

> Signed-off-by: Aman Ganapathy <amanganapathy@gmail.com>
> ---
>  revision.c        | 13 +++++++++----
>  t/t1410-reflog.sh | 11 +++++++++++
>  2 files changed, 20 insertions(+), 4 deletions(-)
>
> diff --git a/revision.c b/revision.c
> index 372d15a97f..d5add748f5 100644
> --- a/revision.c
> +++ b/revision.c
> @@ -1701,16 +1701,21 @@ static int handle_one_reflog_ent(const char *refname UNUSED,
>  static int handle_one_reflog(const char *refname_in_wt, void *cb_data)
>  {
>  	struct all_refs_cb *cb = cb_data;
> +	struct ref_store *refs = get_main_ref_store(the_repository);
>  	struct strbuf refname = STRBUF_INIT;
> +	int ret;
>  
>  	cb->warned_bad_reflog = 0;
>  	strbuf_worktree_ref(cb->wt, &refname, refname_in_wt);
>  	cb->name_for_errormsg = refname.buf;
> -	refs_for_each_reflog_ent(get_main_ref_store(the_repository),
> -				 refname.buf,
> -				 handle_one_reflog_ent, cb_data);
> +	ret = refs_for_each_reflog_ent(refs, refname.buf,
> +				       handle_one_reflog_ent, cb_data);
> +	if (ret < 0 && !refs_reflog_exists(refs, refname.buf))
> +		ret = 0;
> +	else if (ret < 0)
> +		ret = error(_("could not read reflog '%s'"), refname.buf);
>  	strbuf_release(&refname);
> -	return 0;
> +	return ret;
>  }

In refs/reftable-backend.c, reftable_be_reflog_exists() explicitly
converts all negative error codes to 0 at its "done:" label.  If
reftable backend tells us that for_each_reflog_ent() failed with a
negative error code, what happens, perhaps because an index block is
corrupt?  We detect an error return from for_each_reflog_ent, try to
call reflog_exists, but the backend would now hit the same corrupt index
block and return negative, which unfortunately is turned into 0 before
reftable_be_reflog_exists() returns, no?  That would cause us to also
hide the failure by resetting ret to 0.
