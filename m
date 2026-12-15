Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.157
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797296496;
	b=fLU0EnBbd+7Ht5xSN3bR/ilopfE2qcITNNOosIiwD4zTrYiyPibUmhvzHKeWkbVq2gEK
	 kQqPsKwMS4aQEeWIT7ehwiuo7Ls2XWfqKQ9HKmhsL5GYyf4UT1IEhSO/CJHYFSQHisQr8
	 MCzWCOdw+rGuK/pLooBBtW8mAPpXwY8vW3xoBpxo/m5MBBRAadtmvrE2YP9plGchKJesb
	 ZDSjiHs+nvaDQccy4K+fsmxRqZ7ZmqpfRO6zL9cLwHPJCWZZtql+rKC7liihoAOoT5S9d
	 7F89ZkMMLV2ig+2Y54Op155XG8se3CFaUVWxBYLOgId/o9yHX/71PQG4oBdb/Fad+Lw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797296496;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=9C+rA4CY8N78zGWDv1AQha1BNtSKV3oPXLzMHNBpN3c=;
	b=zKnG5B2Y+JfAgGH6RCgTSy/+a1x3qZQAQdn9V8PisByfKEkKY9LFIWiss1y8wTjXCVvD
	 FAo+l2PuaAuBH+gVLP5zVXDNV8QAvuu+EYGyL40cj+vl0OQSU+N4wybk/24NlWfg+rVO4
	 W8fEs4wEEpc/66+zkGMFnPh/34thI0P39K7ilV8IuYH7ch97B8Ehy96O9OzXu4V6fUjhO
	 u47Q+e/YPcO06goosAnVRFiZvPl+yAtZ85b70JCOBSt9u7e6JXcWa7YrEFSQTdjgnsNpI
	 6lwKciyRJqdDDquKp5FTdpH8nAQHpvsIiIVxXhCrg03KdP3bAHJXCWVwVpqheAqyGxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=inCOGKzz;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=CiKaE+8T;
	arc=none smtp.remote-ip=103.168.172.157
Received: from fhigh-a6-smtp.messagingengine.com (fhigh-a6-smtp.messagingengine.com [103.168.172.157])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BDBB606A31D
	for <git@vger.kernel.org>; Tue, 15 Dec 2026 01:01:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7BDBB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=inCOGKzz;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=CiKaE+8T
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfhigh.phl.internal (Postfix) with ESMTP id B6D531400081
	for <git@vger.kernel.org>; Mon, 14 Dec 2026 20:01:34 -0500 (EST)
Received: from phl-frontend-02 ([10.202.2.161])
  by phl-compute-04.internal (MEProxy); Mon, 14 Dec 2026 20:01:34 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1797296494; x=1797382894; bh=9C+rA4CY8N
	78zGWDv1AQha1BNtSKV3oPXLzMHNBpN3c=; b=inCOGKzzhofiM6NFCkyyZo5e5O
	pNbiOHukFfQE6bx2pJvXaGpkYPY+aSv0GqX9tcetgimIM7ui+rRgROa5wdOdNrBm
	ZvW+svWSNMdsKnES/fIe98dv02cjrVTrJCKdSY5B3hWJooDWwryQY7CQUQ0ICaEz
	Xblou94cUPaFvSjGHwMRaOYPIdKJC3Ly/wYaQL83UUQnPme9it1Q5IfQbm6PDuev
	OcPq0F1ih8ARiZrkhxXW/yX3dMmps4slDlJ0Xn5U3/8H/GY1cssm3EQDys+T4946
	R/6HC/g9GcZbU9bxHWTG4BNM0GD4R4KUjIr2tw6jgAlUXynhohiUXypNg9pg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797296494; x=1797382894; bh=9C+rA4CY8N78zGWDv1AQha1BNtSKV3oPXLz
	MHNBpN3c=; b=CiKaE+8T0PQXRcv4dkl9G7nyCDLN5pO0QTX5gcOTg2UYKMAfgf8
	l+KWHPIWoy1caln3FQaIczvbPBk/LZFjrUY/bpa6jW/zDBEkt7nU4kKeS4YQ+AWp
	fr7e2i4GDMC+6b7pSTb9XDqLhKQS3BGaoLfpzDonA82VxVqakgCT5NERcgNjPxmc
	4Vd9a7fCEeKehkOIiEPuZJxoo1qy12vUhwZ3FGZdWAXWITxMEemUBh/exJ6L+k9f
	5wtG15Cq5bTkvE9HdLj+kevBUj9qSNvMs6hjF/N9GSs6ar1f3UAKm1g6J0xvZ+Py
	AbwujG7MdCgOr5NGO/SYrXecpYe3Nidqzrw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797296494; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:UHYT32zk7/i0WNozoezDfmJFQPBrSP61BKMheMLJ9NUp297
	iGzOmpNR7oE5W4kclL8niwY/5cvDhujBVdxA/oEzSiv9tvSzTGVDeID22oZQgGz5
	JTTJNhVwgmE3PJTPlQoK9PxLeyfR54ghcsTeQ5ZbU7X9AswSs+5RRFz3YgZx2vDs
	03CAbmd9tDuplffFjLn6cbTACxJKiwCOcVlFcQ2ijtc/GmbSCDTnTT3zs75Y34nX
	+xOTMgz44d5Nr/jwL6B/rLkiLFKdlTKt+LkyUzwFe0Xg7JehT5RJX3nyVXuAvunQ
	4ENt891wwZ7QGSM4bt7mTdWuQxeHxgjXYzQmTEQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:SbiEtXIREb9uNC4vAR39KkhUzhzG1xzf8FHt3jM+bI0=:e2+eyP7Ci+VpUXbe4M7erNKb+if08wts3JDZDrqatTI=;
X-ME-Sender: <xms:bpEga_Rq4cIDspY4Pnjz_uf1tTUL4ilqY_n7EIRGkEYRaZX3V4AUtw>
    <xme:bpEga3yCMBSDzDlXZUeGGMTmm9Us1F10PyrAspT1QGHhZLRMT4foPsleNV5zZxbf6
    KF64Hvyg0MezEIz0TM_-Pt0ESR17wUDsgiV2XAIyUMYiZ6Beb1fHYk>
X-ME-Received: <xmr:bpEga50EHW6mcEl4aNDvV0yLAgMjWvR7wKyGqa8uZBzc-GzF2ivFNU96U76kGbYS8gWbhY3uIRMfcgAp3IZnLYCJOkvNFNs8Pw>
X-ME-Proxy-Cause: dmFkZTE14qZP/P6NaSLxESZcaT5SN1UMtjzO1zKCqJ2Je/JNT6GzG1VbsMfYzld6azINu2
    YQgc6h8s5fQOXe6ajm8INLI771fv+3H+c7yP6DJ5MIE3EUHgvqkcadCLBT35zdQOxOgQss
    D2uRz5eDlWreogho8w0Z8DG2g6Hxg/K8nRLIoPJEkmxOqi7vALFqz5/pwVEpurTQgoQJcs
    vG87EW7wElJbqS9/AfYYs4rXTs5BxqaIe6wJFDV0Veu2FGX/M7ADE4YeWG8tmjX8EWL/09
    WoZNAVAVC/0FLg4xLlhTr6GJChEBmf3Ljn7Ns4Odi4fnf4s+BUtOM62ZW/c4IB8sTYYoQz
    2pcRI9RRhKohNkIcTNGfXNKTWfBwQdC6L2eYSvR+OfY7KrEqG89WImH/kF39esIg2ObUjZ
    tewzasmFtESwOXrpQ33xy5zLSR2nMiV9kwZ3LVolNeMXFX2RCW5poOlsrst4FvaltAgSWo
    EKs9dFITa59TfkK15KKsnJXhnvzvb9BbxfjhGyQ1BStstKXrPfmv/YyNanuOFky3C7FDsc
    JZ/8JB9AqAW5KTUcmH1IUO/ZXMqvWhMPMPxX3wL8mv0lM8vCgq0mnIunjvHhC2zr8fOzLa
    l90mcV+Qa8gHZsljJlfg/qbo8qozWLxWQc99Oo1BQiFmfIeWtY+VzTZbGT4w
X-ME-Proxy: <xmx:bpEga94SXDTn9YmmH3e48DK_EGvSECYDFlWGbjVb5DBFGdrPv-2_JQ>
    <xmx:bpEga0WyEJrYesIFFjakE523DHabHJjUE_38p3075t2cpwkTF5bS3g>
    <xmx:bpEga0AzeBWqFYoySrTJcwoYqjgCQLJr-KjVKXyDM-6CvE8RsnNe2A>
    <xmx:bpEga75lJGkLhsWrZjatrbN2Gcwii2ytr2NfFQ7UJkzmJ8qds-7Spg>
    <xmx:bpEgaw1LzpRuXtI8pc5lPUZ-nTHDOKssgg8CsYliEyfKiW6EgZcrlExN>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 14 Dec 2026 20:01:34 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: "Alessio Attilio via GitGitGadget" <gitgitgadget@gmail.com>
Cc: git@vger.kernel.org,  Alessio Attilio <attilio.alessio@protonmail.com>
Subject: Re: [PATCH 3/4] submodule: add remove_path_from_gitmodules_in_index()
In-Reply-To: <cd4c0314a4397a04e5e17cc2190e539600230b8b.1797243932.git.gitgitgadget@gmail.com>
	(Alessio Attilio via GitGitGadget's message of "Mon, 14 Dec 2026
	10:25:31 +0000")
References: <pull.2365.git.1797243932.gitgitgadget@gmail.com>
	<cd4c0314a4397a04e5e17cc2190e539600230b8b.1797243932.git.gitgitgadget@gmail.com>
Date: Tue, 15 Dec 2026 10:01:33 +0900
Message-ID: <xmqq8q1r5pci.fsf@gitster.g>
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

"Alessio Attilio via GitGitGadget" <gitgitgadget@gmail.com> writes:

> +	if (is_gitmodules_unmerged(istate))
> +		die(_("Cannot change unmerged .gitmodules, resolve merge conflicts first"));
> +
> +	pos = index_name_pos(istate, GITMODULES_FILE, strlen(GITMODULES_FILE));
> +	if (pos < 0)
> +		return -1;
> +
> +	if (get_gitmodules_section_for_path(istate, path, &sect) < 0)
> +		return -1;
> +
> +	ce = istate->cache[pos];
> +	blob = odb_read_object(the_repository->objects, &ce->oid, &type, &size);

Looking up the section via get_gitmodules_section_for_path() breaks as
submodule_from_path(the_repository, null_oid(the_hash_algo), path) is
called from there.

git.c registers "rm" with RUN_SETUP and without NEED_WORK_TREE, and
cmd_rm() skips setup_work_tree() when --cached is given.  If a user runs
"git rm --cached submod" without a working tree (for example in a bare
repository or with GIT_IMPLICIT_WORK_TREE=0), is_staging_gitmodules_ok()
returns 1 because lstat(".gitmodules") fails, check_local_mod() skips
missing working-tree files, and remove_file_from_index() drops submod.
Then config_from_gitmodules() checks "if (repo->worktree)" and skips
reading .gitmodules completely, so submodule_from_path() returns NULL,
emits a warning, and leaves the section in the '.gitmodules' file in the
index.

Your "'git rm --cached submod' must work solely in the index without
ever relying on the working tree" should allow the command to work in a
perfectly sensible way in a bare repository, no?

With a working tree, config_from_gitmodules() reads the '.gitmodules'
file from there over GITMODULES_INDEX.  An existing change in the
working tree's copy would mean the result of your editing would be
different from the case you want, which is to work on the istate copy,
wouldn't it?

> +	if (!blob || type != OBJ_BLOB) {
> +		free(blob);
> +		strbuf_release(&sect);
> +		return -1;
> +	}

This seriously looks like sweeping a huge bug under a rug.  "The
'.gitmodules' file may no longer exist in the index, and that is OK
because we want to remove things from there" (aka "!blob") might be OK,
but "The '.gitmodules' we found may not even be a blob, in which case
punt" does not make much sense.  Unless we are prepared to support a
case where the pathname '.gitmodules' is used for a completely different
purpose other than giving an authoritative list of what submodules
exist, that is.  And at this point, the thing being a blob may not mean
it is a .gitmodules file as we expect---it may hold contents that are
completely unrelated to submodule management and we shouldn't be mucking
with it either.

I'll stop here.
