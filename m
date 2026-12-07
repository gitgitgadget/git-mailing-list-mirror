Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.156
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796647470;
	b=xD897acJp/fqoO5mvCIXmFU7W1cB1Br0/4iZdWyXbrApPQLWYdlegrS97nOxpyndYg1d
	 T95pNKjIMfZWPemB06CVnK0j6kwJXDcnRX0Xk9YlCZUZsh6/XyF+rx76/kUbhMkYACHMm
	 OH3vLDJ0Jsw57AMVb56zrzSR/0nrwbKis+oKwepJbLARP8Q/aRFvgdUZD5umbCVkEVY9w
	 MLBzl6gy0/ThW1g6N8K23MS9nTd62QmxJTMlrHCTXtnKhKAiJsh0iJKT5gFc4XOZtdbnC
	 35+5o8jniMeTeHBcpPWrkSGQ1AAgt/h3IlC32vXTWOIWl7zp9EroRZMNq/2NfeQ1bqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796647470;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=qVgYXWNrdie3DU64Z3JNrgt1T/k40FBKfZJkJDv1IbI=;
	b=DKGvG6N9FUtaxr2c9xraYMo4++5JGitjNwPdPgyckWSt2MrBaxxYF8eDMSOFm97JLH+P
	 ui+fE4Nf7i8d7mD/kZY8pIo4vmmREZG65vWsL97c2ILd+aGbN54hcc6oXdUj72CqG8Mrw
	 jsuzPKlSb+GHZYXXwbnemkNUm4Dkj2p/pAS78NTZa5rpgWN89xjgxrLGHbhLqKbIKs9Qh
	 udURsMDkks+Bobf8OlLcsCQLjghWBh/ulCXqj4KmndSg1AobzfDpghZ09Te0SKhW2SFeM
	 fEmbBns/ssrRnAb6B7Tdl0qCP6DC9YHAjIySMaR7LCK3n4WVCfkC4O7EHwoOYVJhEQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=j6g7le3p;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=troQIf4l;
	arc=none smtp.remote-ip=103.168.172.156
Received: from fhigh-a5-smtp.messagingengine.com (fhigh-a5-smtp.messagingengine.com [103.168.172.156])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E92C606A31D
	for <git@vger.kernel.org>; Mon,  7 Dec 2026 12:44:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E92C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=j6g7le3p;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=troQIf4l
Received: from phl-compute-05.internal (phl-compute-05.internal [10.202.2.45])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 3B55714000E9
	for <git@vger.kernel.org>; Mon,  7 Dec 2026 07:44:29 -0500 (EST)
Received: from phl-frontend-02 ([10.202.2.161])
  by phl-compute-05.internal (MEProxy); Mon, 07 Dec 2026 07:44:29 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1796647469; x=1796733869; bh=qVgYXWNrdi
	e3DU64Z3JNrgt1T/k40FBKfZJkJDv1IbI=; b=j6g7le3p2kDGq/P7BbltLiOHbJ
	1FrfJifi7hc6KfJUOeMRxQyutvtzSUnrXE+by2MET9+JJ+zLU+7yukD38t2vti8v
	WrK+Tv87oQgnzSKQ3yve75YCPShcBS9OIJ6wgNvBx0ZpCGJ2gbAGbkRL16XpnuyX
	YBggvn+8OFqyo3h5jYKC/beSJwxoEOSpN/TVO12fRSwDFJc39afBss5otaG1+iRP
	hgH6gvwD2ybaxYdXDL3brk1kqPJfI7t14K5FEEze/5KLDFUhsjcUuEji5A2wvf0v
	I1+YT0EEV9J+3zQJtm7LwW72RfG1ophgKQf8BonUFKur1AthEQt4VOKZxxpw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1796647469; x=1796733869; bh=qVgYXWNrdie3DU64Z3JNrgt1T/k40FBKfZJ
	kJDv1IbI=; b=troQIf4lF22Gkm2CVbxD0o6stTq6kodGoSgHfFgwbYdFWFg3cg9
	sZIFd0uCQgJx21ydMxEaGSp5lblmXBoKjdcGB48FKKnkJpSc/2gGGLEqh3L5xCIG
	pCyOwNQFj4Us7BU/cYvlgt09TVRV2AV2P5EsFiJoKYs3XwvBIWdjzrwSWh18b56a
	J5XZAV+ceKzRAb7q5hl7vs9K+IUfDqJ258cv7eB5ocJkjPNFeqVafaDjvZaAP+X3
	h8cX1NCkHtBjEQRAVRR9hROsj9hSnPeflNGz5J7wXCLvnp2u3TYUAp9OI/7Z/eWw
	WZpXfhVjZ9AB7KhPq6QGjn/vtoxMFeueSEw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796647469; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:q3KV5flRfQkme7muLPs1X6hoZNGy946bRjFBJtzrAsgHzRS
	ypwKFStfhwpDPpwS0QTtzjegQ4QyG4AES0A5EmkiDmKhtKzAL3Dg5h5PyPpKx584
	j3cx4cIBj0BAeQ2xFQ/ZeWeJZ8qFidNgttsnBGTUGRsmP77Og1AheAayuGPKaVAd
	3cJtAsbhevIi8gYhtDKWQHUFBvmYo+l32eKOa8N2mjUcis1157W8QfiFPYIW9YCI
	Oo5LUuh/U4+Oygf8Al2qRrBwscQY1Llqndv4VvkwIyxJocR5GFxKmMj/i7ZRjl7p
	derr5bfAOt0Srr1qFB60u9l369z/EkiEElTO6Kw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:VRfIqzzfH+2sfiq5z5DDUH1gvurOTr8uC2E+EBku2NY=:wtcM0rCpKUcExP3ovdkao70goVieTmv0W94E2VGfVNs=;
X-ME-Sender: <xms:LaoWayZqdPHWjEkiVzOaQf_e5hYJpglsPmN6vySzOTXm86rrkSwP-w>
    <xme:LaoWa81NyeYcpP8Gl-bTymBEfsEQpXAOP1aKQgGourYP5jqNZXtv7mvywmiulLNs4
    ZcCurMgdfUQGcG6z0iTpH97s7FvNYozkVmE91DoO2CmVOcen_akj_c>
X-ME-Received: <xmr:LaoWa6VWFtMgUohvMsObHpWRbauSxRDq5ikXEHVPF01RpXs7nYNCCNNhxCI5vcYQ5buR6polf_3U6n9bSSveu7QIfGw9hjSpxTTd>
X-ME-Proxy-Cause: dmFkZTEaynTa9lWiGFDy6EdbTpv2NK/QF2Olq3PAy2mrGjYks5OKkVd/iCglWL/rn1PO2M
    mJEj0KOoBqGhbpWqxkMB2d24yVlyIcmMpWLyNgfzjLC8cK6t6oojIWD+3BOPjJTqRESmIu
    hKZm4+7EAh3KQ0H8Ei9J8TvrOuWV8iKZh9+EljijXWkKcHnV1piLLpdqw8/aP6h5r4HRRc
    lDAlmpbLl/Vyyfc/OFPFa1K/xSoNoXp7n7FJ+vuRSCr2qGjorky8OKD2bJDKYwvRjMXJM/
    RAn83dvHlDXLC6Tkr8T+SPFeZHYtkuqNuGQWm56BhOYx2XxtCEHglxPXKNPPKfyjJFCWTO
    yaXvuA+Q87tUx7ceBsKilqZqGxdNVr0laYMfJEUDzR8y+kNYGokahAthfxZwzoYz7wyOUk
    6P1JfCF/KEx2kt08evbSfzhVSdaQzUMiXNAtBJmRZmVa+hxz5oxWn3Idgl7A0hZSI/gOhS
    ytRxwVCs63ZXC/3m5CsMISt5nmcbNzNi4baoVF2O7CLTO6WqEdFTqYaDYCaS5ek05Y0qvu
    vBz+qdN/YwaqP/Jz7tlA/SquiYp3kghswVoIso+XtI+FdbIlJPhf3vWwVnpZM3ezulzQ57
    Saby3Y6oH7pU/1U3JKKXKztd030dxqPcKRTy+uFwAft4pJdxKVC2cdbnTcsg
X-ME-Proxy: <xmx:LaoWa-WlQdGAqvA83iQPWFb0RiOg7evIHQR5CeYL8vvTGmSv7Ph5GA>
    <xmx:LaoWaxfcfAMEnYQW5hrs2806gODYAhBK7D1vhP9uirOUlOi-WbyZlg>
    <xmx:LaoWa_Xgq4v-G8thvqMX8x1WZ0A5KhB8U9lzfS4ZhqbsAX-YLYJrWA>
    <xmx:LaoWayfw-SkFeNpwMOz6kfOEFVpDoFdBOdzong2EkuVdhgV4A_gFnQ>
    <xmx:LaoWa01aiCxHvA6e7pomaWlZ7r4kmq7Xi7N0MrAiht6aCPVQNSiftydZ>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 7 Dec 2026 07:44:28 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: Aman Ganapathy <amanganapathy@gmail.com>
Cc: git@vger.kernel.org
Subject: Re: [PATCH v2 2/2] refs/files: sync symbolic refs to disk
In-Reply-To: <20261207050325.23756-3-amanganapathy@gmail.com> (Aman
	Ganapathy's message of "Sun, 6 Dec 2026 21:03:25 -0800")
References: <xmqqik16f1s3.fsf@gitster.g>
	<20261207050325.23756-1-amanganapathy@gmail.com>
	<20261207050325.23756-3-amanganapathy@gmail.com>
Date: Mon, 07 Dec 2026 21:44:27 +0900
Message-ID: <xmqq5wx55kgk.fsf@gitster.g>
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

Aman Ganapathy <amanganapathy@gmail.com> writes:

> diff --git a/refs/files-backend.c b/refs/files-backend.c
> index ae12d61471..b166d4c8e8 100644
> --- a/refs/files-backend.c
> +++ b/refs/files-backend.c
> @@ -2198,13 +2198,18 @@ static int create_ref_symlink(struct ref_lock *lock, const char *target)
>  static int create_symref_lock(struct ref_lock *lock, const char *target,
>  			      struct strbuf *err)
>  {
> -	if (!fdopen_lock_file(&lock->lk, "w")) {
> +	FILE *fp = fdopen_lock_file(&lock->lk, "w");
> +
> +	if (!fp) {
>  		strbuf_addf(err, "unable to fdopen %s: %s",
>  			     get_lock_file_path(&lock->lk), strerror(errno));
>  		return -1;
>  	}
>  
> -	if (fprintf(get_lock_file_fp(&lock->lk), "ref: %s\n", target) < 0) {
> +	if (fprintf(fp, "ref: %s\n", target) < 0 ||
> +	    fflush(fp) ||
> +	    fsync_component(FSYNC_COMPONENT_REFERENCE,
> +			    get_lock_file_fd(&lock->lk)) < 0) {

I would have used fileno(fp) but get_lock_file_fd() would work, too.

The two patch series is nicely done.
