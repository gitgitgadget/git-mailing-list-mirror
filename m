Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.156
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797570418;
	b=OkSoJgJF52poKubwyArIfLBGd2YElIuNRElfQ4K9/fZPNl85XIxyznKzRI+9zXvQpt1q
	 gyDJWu2WOvsqnH2MkUVHe6NM+dufpYt7Ro6QcMtl/1XR0pSWtFf6A6v69swwNSDsit7uG
	 qzwjLoFLdb0HSHqU6LwKWhUUAZ1GUstRQ88SClLByExZ9mu3rwpMnhpw2l57mjXwelRsm
	 PACPiy0bMj3tDIjW9p+RZwirKHo9QAc572kW/fXEkTFvCs1VAHr4iZiYMDTX7V+6wpQe6
	 WH0fKBv7SgXneDfKWgjekVOz5Yd+VczR86wSg7BqR3/VBjKMbTEQByTdYlxr1CNoRFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797570418;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=2vsMSgNAXtexYNrQpI3As8A2hkhD0M/J7mXky2oH+zM=;
	b=dZbNX2xGW2LMtL8E25FRDOtWuy2jUw/4i3BLJ62HXEayIacgmgpDO58NsYvjxOoJiUZN
	 CV3XqLHenAMatO7IXCT2uvubQozClU0aPkr91WV/MgQ1mHO85rKIRWW0qfyqYPll607+p
	 TWD77BJPJo+G6xNtmGiru0KAjYfk/Woaai3IycdC++x3v/7GOcOcdC3LwQ2mSQQI7/y8r
	 8XFsk2x2uM7qUrswYv7yEpqEw3aiLWlB16/yfkmaGvPEAsX4EMFPqq87t7CgNU+fXcF70
	 3DNdslz3v1qKqeXC1REYGYTbpjUNuRDrNA/Z8SXCGcodUqUNHmsnCrS5WTAu29LEFgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b="Vv7/Bs25";
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=eCOvS0oD;
	arc=none smtp.remote-ip=103.168.172.156
Received: from fhigh-a5-smtp.messagingengine.com (fhigh-a5-smtp.messagingengine.com [103.168.172.156])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52F71606A31D
	for <git@vger.kernel.org>; Fri, 18 Dec 2026 05:06:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52F71606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=Vv7/Bs25;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=eCOvS0oD
Received: from phl-compute-03.internal (phl-compute-03.internal [10.202.2.43])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 88AA714001F3
	for <git@vger.kernel.org>; Fri, 18 Dec 2026 00:06:57 -0500 (EST)
Received: from phl-frontend-01 ([10.202.2.160])
  by phl-compute-03.internal (MEProxy); Fri, 18 Dec 2026 00:06:57 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1797570417; x=1797656817; bh=2vsMSgNAXt
	exYNrQpI3As8A2hkhD0M/J7mXky2oH+zM=; b=Vv7/Bs25N36GHyuJIPeykP6ItA
	MvvL6WCBXr/n3PCKkp9YFIKczZJXPA9vPD/PWeazpTuDkNeeD55hm8Mdrpzh48or
	6C62pUwSWcYSfJATmzApZ8JmmvXfKSQmzcUmV0woDyjtQ7NxVGB178qBFvSK9Q7k
	it/Jf83eWeZseh5SWzO9Gj9dcF+yE5040uARzznihqUddVBktP8WgwQfrqJBSMxU
	3eAaOQzCPtv2hzqlSS6VZVcaCgJN4EWKJC2xC/D5atY2NUyN7YUzv12Y/eLhwsoh
	+/3LiOI9RrJxNLdUs7nr7Uu6kpaqlGaN3S/Ua08RSPWzGjjxdUup983nZ3Zg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797570417; x=1797656817; bh=2vsMSgNAXtexYNrQpI3As8A2hkhD0M/J7mX
	ky2oH+zM=; b=eCOvS0oDCJQpZGpRmKPrXecMGCnHMUw2NLJc5ONQuioObA75/ua
	3nknJb12cNi2YKfgvbeD/Gpyqa5iODvKki+XLIDnisi0jbkmqOjtCTBLRwzOqBKQ
	iy7W12k57IpfEIiQwsV4Gzuo5Jxp8Da6F2f1+AG99QeZg7S6dlXbsgmUbHUe4sfD
	OITyRLIDCAL2Z8gm+i5V2sXDe1nBqsI1gmDLUDDMuHTPsnZmGDbHiJ5LrBSTVUar
	a043TrcpFd+zTqx86tNOac0TxmdOJf7S1GgCSVLOhkOx/PmrzFlGVKM3I64/XbNA
	eObGlIfXTTIV4b1RLbHrTzM27u0VITjiAdg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797570417; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:SjFEVXg36gmEjHq56GWlG6KOd5JeEsS562LduwlT0wqCuL6
	Ny6yAknOshjsvzcVPz4ZI0AswcWGZsnTdanauYmumdexMICxqLc5GuSX/kaiYQDE
	G4tU7nTzqrfuItgScJMiSzrhZbHUnveCDEGPmgYIAdOQcQZdPvf6HKHDC6MC4XPg
	SJgKGMWiNTNOi+/EMcQZYV0J828F8k0csTJS2pKN43ZZ1ieCnhk+NGSg1gjPir3r
	Vylz6CLvIQ6e8lr/PrF9FBrLS6/dl1TbEd7d9WKzvkkqow6F90AjYGNiU4dLE4Ba
	0mv2b6Hdt2ACOGOGXKp4rmSebEMOz569BDv5jPw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:mK2nXHGWyzCUzd/kNLRxYKynRD5JWcxHf682Ju1++GA=:wXzmn+xvfHa7LYVHZf+hKfkiRNL7vfS3Y3Gs2nBk29E=;
X-ME-Sender: <xms:cb8ka7Kltn0ghGh0_hhyUgUFwEL_-db134r5nNfaWKqhiZ5GwPHdCw>
    <xme:cb8kay26K7PVXZOdwFE9sNQ0O4xW-8oVrGzjVwNZPZQVfa_DogNhcp0IcF50G1nDt
    UwtlrOLf7CYEjO2POPb8GuTxpS6OLCdW2d-5lVmSCrCLRVaJ7k>
X-ME-Received: <xmr:cb8ka9gNIoOSIqqZzZvfaC1SMFaVeAkFjjEbrdpVw1dJtQt10xhs9N-NiG-24gONuOuvgjZvV-l8RMFNg064Ce9aUM5orbLBXA>
X-ME-Proxy-Cause: dmFkZTGfeSstJmpnGtMyr0NcKGG3ipvwB5gbfEJkt/YJEaYi6A7jJVli6Y0yimnPuCHlxg
    fd4PcrljwaZNStIYeupSetEpd+heMAdKSGQsYMiBgvUQFxxIKIf4hmV6sG3WlRZ/Q0GNyN
    3dMh2lS29mOreF66mByYbgZl48rpYvl43ZmGPugwOOINKb+jx3KnCrSc3teBO7dxmC2Q8n
    s9qTGNRni2aUlDvOWJgXxjq3NHnhJvhhA4dWfLlsmH6zURtrz9xIBUp0Gc9X85YleZHXRS
    Nsl/anhqEz9g03qrnrkATKV4I6YjlldIhqyD9r2k8battzglXTxy1s6dZMc+syvUGDlwuI
    PoealxVeq3NyWn8VzqxfNqP1C4IysaIwI1F3WeLTGadOvxrMiPTUIdW1nClhf3keZOimE1
    sRjvTAm+14pTN3/mwcFdmr4lGpPcRNCJYs49eKuAT2WVpO+4hscQxccpMQ29hHo6MAF7wc
    HZJ9ARH9QZ62D4TmwNOgg7X/m9saRIUOcRlQHYAN5IOx85vq1MPQjGkZTF5/bbNYT1luiT
    PcgGNIdZWs2sczOMJzzBON5AaXsa0m828JTULN4/BcvqIO6vochPKgISxFeHmEwvA2kI3L
    K8OEgB78Xp6vZyAmNkPsiCPEAnGH77uU0jVHRAxnSaTmUjbRKuKheyPQDgmg
X-ME-Proxy: <xmx:cb8ka7Vk_WSqwCURujEEz78r1gjg4DDPkz2ORsEP74Pw1skL3hgvug>
    <xmx:cb8ka0VOsNvp0bvhaUfHGG77_EjrKAILRmuTIwzMsAMHWRiJ7zDZ8g>
    <xmx:cb8kazhwL308kipFm7R96H1eQ92QwmlbblJ2BvUsH4nwXyyyZbOhaw>
    <xmx:cb8ka3aOrf2Vg2IY62g_3cAPnLjohH-0TgQT-ZkdKHHSq8wTR2MnSQ>
    <xmx:cb8ka6uaK0_TrD_r6xf6t6LaHHGRs682HCDhhjBLZzR5OwEussJtRc5R>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Fri,
 18 Dec 2026 00:06:57 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: Christian Couder <christian.couder@gmail.com>
Cc: git@vger.kernel.org,  Patrick Steinhardt <ps@pks.im>,  Tanga Joris
 <tangajoris@gmail.com>,  Elia Pinto <gitter.spiros@gmail.com>
Subject: Re: [PATCH v3 2/3] apply: use size_t for the size of files to create
In-Reply-To: <20261215130518.2584405-7-christian.couder@gmail.com> (Christian
	Couder's message of "Tue, 15 Dec 2026 14:05:21 +0100")
References: <20261214165047.2377520-4-christian.couder@gmail.com>
	<20261215130518.2584405-5-christian.couder@gmail.com>
	<20261215130518.2584405-7-christian.couder@gmail.com>
Date: Fri, 18 Dec 2026 14:06:56 +0900
Message-ID: <xmqqld5ntbwv.fsf@gitster.g>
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

Christian Couder <christian.couder@gmail.com> writes:

> `patch->resultsize` is a `size_t`, but create_file() copies it into
> an `unsigned long` before passing it to create_one_file(),
> try_create_file() and add_index_file(), which all take an `unsigned
> long` size too.

Ouch, that means everybody on the callchain needs to be updated in sync
to make the whole thing consistent and updates worthwhile.

> For `git apply --3way` with the built-in merge driver, this cannot
> currently happen, as xdl_do_merge() errors out if the merge result is
> bigger than LONG_MAX. But we want to get rid of that check in a
> following commit, and results from other code paths, like external
> merge drivers, are not limited that way.

Hmph.  While at philosophical level I agree that not having an
artificial limit is better than having a 2 gigabyte max limit, I
seriously hope that the need to be able to merge such huge blobs will
never become commonplace.  Well, at least during our lifetime anyway.

> Let's use `size_t` for that size in all these functions. Everything
> they pass it to, odb_write_object(), convert_to_working_tree() and
> write_in_full(), already takes a `size_t`.

Good that the cascading fixes have small number of places to stop.
The functions this step needs to adjust are all file-scope static,
which also helps a lot.

Looking good.
