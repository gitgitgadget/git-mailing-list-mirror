Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.158
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797973102;
	b=bvmAhwi/gTfd8f0nRER6DRt9pyu8SilmQkYOJFb/Ysph8g71ncqE9JpKCptSMEmcq1mo
	 TwniGzP8tNuYzUOabyaG+Cpu1ssI0uR020izimcr4H2PFqTr6X4Fdu3xnKpQeB9BjXDv0
	 lpTrIHh2Ve1VH0VjKVIZ0mh5xeRoZPQLYwxuQwPncRB2PBEDEN7kt/p9tatDJ93TpiZGU
	 lkj6+h6QfWsIfC2icjB5k2xM+C7l7+ytJYUs9agRuraKlk8vlNme+oNEJRxytf081WMrS
	 iFMzcnuskVZgj4alu0L1e4i/RtNrVh1R6d0rL7g2zTaddkfoFurl+fzt9Ean1uAonrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797973102;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=XDg9WPgX0R32KUgQ9cr7LBNEGy4QorKSFfvniUVCfqo=;
	b=Jw1UTQXHXDmMqksQ3Xe77GDUeuWq1V+wRwbkNiN9/jtr5riui5eY7pFHr9XcqcZuppMq
	 Gmxy/OiCMTOBSGGtdRk9NBwO7sDQMmuatwDxHmsEbf5iYipNsxjRVltUv+Iu8we4WOPD2
	 u+f/EoMR3gZlzThI1AwhXH+mjGIes7W0tktUH22smxYSrjnf8vSK2BQJ773+sCyklz0yF
	 01SJAMYb4dPEqYCswIQXBOCTIrmQy5BhsADNIPS/tzmQrW/bIFaU53B4rBsTpXBhvpt53
	 VjNFjZCzROlAzm4/PPufpIM3gZ+ugLZjsOnE+wZIsCQ9GhjDaPPrfO654gxhXWD7YkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=mmGspllA;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=c35ZQd6x;
	arc=none smtp.remote-ip=202.12.124.158
Received: from fhigh-b7-smtp.messagingengine.com (fhigh-b7-smtp.messagingengine.com [202.12.124.158])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FEC1606A334
	for <git@vger.kernel.org>; Tue, 22 Dec 2026 20:58:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5FEC1606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=mmGspllA;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=c35ZQd6x
Received: from phl-compute-05.internal (phl-compute-05.internal [10.202.2.45])
	by mailfhigh.stl.internal (Postfix) with ESMTP id 83B5A7A0166
	for <git@vger.kernel.org>; Tue, 22 Dec 2026 15:58:21 -0500 (EST)
Received: from phl-frontend-02 ([10.202.2.161])
  by phl-compute-05.internal (MEProxy); Tue, 22 Dec 2026 15:58:21 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1797973101; x=1798059501; bh=XDg9WPgX0R
	32KUgQ9cr7LBNEGy4QorKSFfvniUVCfqo=; b=mmGspllARfzNiUfbG7Ng40QY+r
	YFyBQn6ceqZSk5BCxcX9K/u659YHbjWDAeoTotXN3iUh7IhygrQGA9UfjZHezlcs
	MpgpRJNDR12QSreKF5RcCQoPuer23dArJCZ012kD89yEXUS1aT3Q7aeuVeDzySE2
	TRtbrV7WWQVsOGkP4Xi9qOMvPcTArJXbU6K306KTgYPIH0PF6kZ8D98F1hzxkDSj
	M4Nr4f+jOcGtc0sigqyLyiDpDy8boAyI1AkYL1jbCaU8IO5d7HHxefQ7NxiQjwpr
	WtPJQ6ntE5QfZb0p74C5/cdUiohpBF3fd9zlyNzn4TE6pXAi7br3XIOmKOnA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797973101; x=1798059501; bh=XDg9WPgX0R32KUgQ9cr7LBNEGy4QorKSFfv
	niUVCfqo=; b=c35ZQd6xTT83jS/2AmeZqH06IUlCgOX6XYZF2eomDszJs/Kg08f
	2ari7f2DH8heBvfhJv4ExmeE+XQcaDN68BDiZkQxRl4QX3I2WOHJ02JmheitGv/1
	kju1Az241c2FVqEYJBGZnXvrpVTU8uw+lGl3D7K+On5V6DDYOUJz7ff+RQbS02bs
	YYouQSQa+qP04td37NKxXYMOmD9Htd+zmJjCDvif9JUNJ3rSrGM5vaAa89qjxfkZ
	UV689D5itT1uJoqjNXo6QEF6EQkztIKOWloYhmumJEewWkRs+hUDmUzo2bCn+gyh
	zeBuMySQWU5/UhWOx/psqZKtPoGFm21mkdw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797973101; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:TjLesxFIyPj+V6GNL6QkSDBMRCdU0verJo34EpI85izEmbE
	j+mBOLN+e8CW2sPLl29NGDK1uTi3YyjBieIy0uiCJYwSyBmnj1ZpRBd96ZRSf8em
	uiKz+WrCQj5G3+xKxFHyZFcH3RaPoYpNaQmfb6fVjOmJpF91wz1nN7WE+D1zgvHK
	JNuv2DB1Nk2xsSFr/4BKqJSaAgLwmlo5RTw4BVrR3ZSU7QOGrrHpCAH/0PCt0060
	4tLi382buh/aHorY2QPjh+nxsR0rtk141eocz5LPzWW6GnvlNlZUlfmL7q+LoMoa
	Ndd3NDi/baN2V6T6ERCOfa8FB/o1+kZZSipEdWg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:FKefmFQQH1DhlXoAtKNdMCmIK+4/6dgg9pXO8rQJrgg=:rXO4YN4fDsvZXdw3Umt5MD0CiRZlCHQ7r29oQGhTZPk=;
X-ME-Sender: <xms:beQqa2s7Ia56TVukHHN1lbgKXoCMcbU0ONzVDSXwWruvskbylP9IEg>
    <xme:beQqayVVWavgtrSQC1Oxln3NyEFjEWD4sUerGULvGevlfLieMYTbiVq8qzHPnl-e4
    f_L34UFYaUOrCzJ4vbB1CyRq1c02nDaw0zbzsRk8v8joVfx1cs2PyVF>
X-ME-Received: <xmr:beQqa6ERt27PxTrd6Ih2_19WyYOBF05rIzPiFnDn_UH5FYN_SmB4ecuuoMxpIMFza32YIYkPJlog2LixCK9s-YJIfKOvCZzAkA>
X-ME-Proxy-Cause: dmFkZTFdR38IECti2pbQAOKwNArcC5oHF9JsqTYdeqxqVBRW+Jcd3BRAQjrxzBofszwLvL
    ybcgqO7+301ktk7s4XSKKuaQ5a7DtqK+zX8dLgUqlSxLBp0e3e/LrDVFi+7ojE47jJ6qUs
    xbhdgWw2aVvBs3Gt+BX96o+83GuzJ1l5Hz1dJnvbrf7XTDQMblXsFU8FQKkE151u1knaZ5
    l41nQxW5quInQQDMKmHLaSObNBdiWzmbv1AQSoQCBx4NL6D1NjQHzsbkSTMJiij2kLeCtK
    mhX/ujpFKQZck7jdXj1ZUNoRkrTeBBjN52wgVG7RYsCvxekO7H8Pb23qOybKw6LR2nKuIs
    iuWeFgqYJ6Ku4Yr9EDmwjwvNqIuhuS1BDgUmNtKQveQTzrO/wJJdGnZEqA80FDzMUojAZh
    KnZCmPkyz6Z99cDxBhXD2uhSwuOFD0PV9SiyMuTqL6uUKociOpEOePo3NtLcVmnX937UjS
    uNrCnKQgpK+8jgMAF4Va23KsvRFwRrmXZKO9cnVkZ4hMwsXEJ1LH1qg+lD1E95VgZmD3dg
    PGzTCIbEnx3orweTgKmWlxD67pzqh5K/N3rzzNaM2LABEoK8O7SC/vRNP3O0SBNC05uolj
    WxKPCQ9kHAUuCCRehIV8g0HCkMIaig+ueEGOmQZqLkW7Lb5pk9FYzwRBKCww
X-ME-Proxy: <xmx:beQqa81R1gEyQd3nfk5AwooWcGe48G5VeM_C_33eXEIYidnzB5q0OA>
    <xmx:beQqa0O_0LnI2azL5shEqdcJ6y8iNcC8orvFYXr3EMzeJunmjjzexw>
    <xmx:beQqaz77dxlqv89iWAyehXhAZCzWV0RJl2FySuA1ivX5UN1nda0X1A>
    <xmx:beQqa231MFtT8v6HuvDxT2hcElV47jruHz-p1Wy3qOclm1laWN4Rwg>
    <xmx:beQqa7O7zXpIKs1dcSAAed23SxGBwlYhKRXCCQlMmkSIkIleFqo6l9GE>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 22 Dec 2026 15:58:20 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: Elia Pinto <gitter.spiros@gmail.com>
Cc: git@vger.kernel.org,  Johannes Schindelin <Johannes.Schindelin@gmx.de>,
  Patrick Steinhardt <ps@pks.im>
Subject: Re: [PATCH v4 5/5] notes: avoid truncating the size of concatenated
 notes
In-Reply-To: <8f64f5e521976fbd5bbe6f4879ca1bfb473c2558.1796728916.git.gitter.spiros@gmail.com>
	(Elia Pinto's message of "Tue, 8 Dec 2026 12:35:25 +0100")
References: <cover.1795069177.git.gitter.spiros@gmail.com>
	<cover.1796728916.git.gitter.spiros@gmail.com>
	<8f64f5e521976fbd5bbe6f4879ca1bfb473c2558.1796728916.git.gitter.spiros@gmail.com>
Date: Wed, 23 Dec 2026 05:58:19 +0900
Message-ID: <xmqqecb9t4lw.fsf@gitster.g>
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

Elia Pinto <gitter.spiros@gmail.com> writes:

> combine_notes_concatenate() gets the sizes of both notes as size_t, but
> adds them up in an "unsigned long". On 64-bit Windows, two notes
> totalling 4GiB or more give a small buf_len, and copying both notes
> into the buffer then writes far past its end.
>
> Besides "union" notes merges and notes.rewriteMode=concatenate (the
> default), the function also runs when a notes tree has more than one
> note for the same object, e.g. at different fanout levels. The notes
> may come from a fetched notes ref, so merely displaying them is
> enough.
>
> Compute the size with st_add3(). odb_write_object() still takes an
> "unsigned long", so pass the size through cast_size_t_to_ulong().
> That way we die on such platforms instead of writing a truncated blob.

Using st_add3() into a size_t buf_len avoids both the LLP64 truncation
and any 32-bit size_t overflow before xmalloc().  cast_size_t_to_ulong()
makes odb_write_object() fail safely instead of silently truncating when
"unsigned long" is 32 bits.

All look trivially correct.

> No test, as this needs a 32-bit "long" and notes over 4GiB.
>
> Signed-off-by: Elia Pinto <gitter.spiros@gmail.com>
> ---
>  notes.c | 7 +++----
>  1 file changed, 3 insertions(+), 4 deletions(-)
>
> diff --git a/notes.c b/notes.c
> index ec9c2cb150..05da28b8d4 100644
> --- a/notes.c
> +++ b/notes.c
> @@ -811,8 +811,7 @@ int combine_notes_concatenate(struct object_id *cur_oid,
>  			      const struct object_id *new_oid)
>  {
>  	char *cur_msg = NULL, *new_msg = NULL, *buf;
> -	unsigned long buf_len;
> -	size_t cur_len, new_len;
> +	size_t cur_len, new_len, buf_len;
>  	enum object_type cur_type, new_type;
>  	int ret;
>  
> @@ -839,7 +838,7 @@ int combine_notes_concatenate(struct object_id *cur_oid,
>  		cur_len--;
>  
>  	/* concatenate cur_msg and new_msg into buf */
> -	buf_len = cur_len + 2 + new_len;
> +	buf_len = st_add3(cur_len, 2, new_len);
>  	buf = (char *) xmalloc(buf_len);
>  	memcpy(buf, cur_msg, cur_len);
>  	buf[cur_len] = '\n';
> @@ -850,7 +849,7 @@ int combine_notes_concatenate(struct object_id *cur_oid,
>  
>  	/* create a new blob object from buf */
>  	ret = odb_write_object(the_repository->objects, buf,
> -			       buf_len, OBJ_BLOB, cur_oid);
> +			       cast_size_t_to_ulong(buf_len), OBJ_BLOB, cur_oid);
>  	free(buf);
>  	return ret;
>  }
