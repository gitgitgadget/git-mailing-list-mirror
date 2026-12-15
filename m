Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.148
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797294696;
	b=oxEGS30drAP7bGYGjAiMTctBW+JnuMDnf3vizQNhTNaOm62WXHRFF94xPIMMI7f5W4Vr
	 Y7f8yFZU6PjPdogSMi6DcqDOel8JsX3STDiHyrzF9Xo1M1ZnDgg2F+uZEQK3yyBaRLWbD
	 GtSJ6CLQlZCK6lPzP/sA64NtvsSO3beCDNL4A7VWjDvVJ4MZCug8vkWW8kVsJyWdlHpvc
	 7lAOxxj67YAPhe/tnwLWsk0cPV7FaZA+t7fVplpIhXmtZLVdl38bF+NAiRbP4X0f45itd
	 mm9vkQt256y51i0kRmXhNMIAwQWTu3V+uC2S7NPuFe3po91ndQmTH4HBvJrDuHwcjkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797294696;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=yjd2kdd8EwD7Ntsfiot8WKolm1lfZdFkUfBGW3yJGzc=;
	b=ZP383ohKixZuxl1yiycaputqAxk0Gcn6q5bDxoLhAvUfn6DZoriMHLOqG5HtQn8FyxzP
	 m/OHaDjQ906FjtGPGlikegg3k7kYLazCUHIxtSTZa+5uXxQ7UYuYLGEiYdTYpoIyrAQSf
	 jGrfOXC2RMwPzRbSUkczQL+LDSuOht9dfuEGwxq36LXP3eFDl2TuDIVjKzgF8dpRTU5QP
	 7C3DhFUnBFySih6OdFYgDWMNruAfTArX07uhHdrBLE6J91HS0lVy03GrXCr4iuR8JxFOf
	 /zwky4aNiFL4oT09VjCsnHEFSOvi9+AHgIWQqfNMdqFpDL3NX3VEZt2s6CHoCf06IDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=KqxzNmte;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=qrKrko1+;
	arc=none smtp.remote-ip=103.168.172.148
Received: from fout-a5-smtp.messagingengine.com (fout-a5-smtp.messagingengine.com [103.168.172.148])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F273606A31D
	for <git@vger.kernel.org>; Tue, 15 Dec 2026 00:31:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F273606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=KqxzNmte;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=qrKrko1+
Received: from phl-compute-07.internal (phl-compute-07.internal [10.202.2.47])
	by mailfout.phl.internal (Postfix) with ESMTP id CE248EC0053
	for <git@vger.kernel.org>; Mon, 14 Dec 2026 19:31:34 -0500 (EST)
Received: from phl-frontend-01 ([10.202.2.160])
  by phl-compute-07.internal (MEProxy); Mon, 14 Dec 2026 19:31:34 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1797294694; x=1797381094; bh=yjd2kdd8Ew
	D7Ntsfiot8WKolm1lfZdFkUfBGW3yJGzc=; b=KqxzNmtemNj1motucVvWviUckK
	+bSRtFc6v2jGv3e9Qtf3VsFqTf5eDr5DU/Wk8yStkUofSR0+ra7mnmu0+boNEAtm
	mLk5wCVFvg6DiYgUMbQhNZLVi7UymunOhFnE3hwEUUU2p10tABjdJsx5wQFxi0zG
	xiQMIeG8o1K+KqTP6Aue8WcYcROJaG+sUXin6cT76ARzQovZuUtDk4q3Y157aIOi
	MoG5NX+QV7dd4bmzipBL3bWTLu/oBFlQAh+zkLwZdLgMim7Mnc4441myW/0OKg3d
	m3wjAGo1Sn6puYAs5PgAyzzOD9acppjnLp6uOI/0s2Ah2zyMqy8npyJ4GftA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797294694; x=1797381094; bh=yjd2kdd8EwD7Ntsfiot8WKolm1lfZdFkUfB
	GW3yJGzc=; b=qrKrko1+yqNo7xzvZRCMxY9KHJ5KGkTkVdCH2LvZ9fe0WoyhxFZ
	6rbbmy8vphx9IjuX9tBTp8aTfasRz2mqygKcAJZQ7vBlWZFc1lKxKHe0oGBKyJeo
	ISe93jqCjmX6r2miayHZzrmdWmfGiQjb5JkCjkkNppkfSFv6eooLa9JQivKsJrzA
	QAQopSfSjUdaF9fBPQDhX3Im4j48tvOZBUtOyjFDrzOMvgBslci2oHTsRjmvTFO3
	0K46aorViK9tHgoqQQ2Br3JW5yrBRTTpfj/hUSn/Ew+7o0wXzNnuT65dGELS82Zf
	Ro/yusgYquzh8uSTNgkmINc0Mzr2mgzYN3g==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797294694; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:stAm2S42KRZE049jLvJx0P0ftwnANRnnudCQzlagDqz+cI4
	gMBZ/iHrim0nNtvmqTRu6FXIRz9msfkSgrqOC7In7Xq+DZnkOUX137p27DJd6tDr
	98ENIq4YcvZZxWogQNI1WSujRqqWblhZiq08Z1zPManMPbEOawHHN8eY7lL5yXM8
	RdWxjXOAVB3GNIUKFeR6MU3Dl9U/Mg1YKwGixqkzsWV2bs9Qwmb+/Y28fBLXnqw8
	bATJwyTJ/IoDk6jt7AQhH2QEZizwam7nhUpAx76SEtIEXZ9UCYTYu9PDvhjdQzC4
	u0A2GtpVSerWpT44AASobnVUSBdpliBbHxFUl3g==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:F1FVoJ52wJgtHzIvzipEYDvMo45H5Fj/CXEAsYwkQOs=:pMmCiKivjEdz0NdVjyKrrX72ywmBdfwcEJzQGibDIYo=;
X-ME-Sender: <xms:Zooga534kte9HkH1hHdijXrFjUV31cQwNVjM6pTt2Gn2WfCzCahbHg>
    <xme:Zooga3Gp245uXY56YS7QllQJQChbM6qnHXkWvFgIm1OavzaQhA2qumgp3RvIVG-tl
    bOY0kNSN-E321i5A7SD_HGUSJA1tSHgAKlcyv2iFqdiPPczUj1WgNo>
X-ME-Received: <xmr:Zooga-642M3No6rLHbkihmmwVB-OzORtYzza6_UXGkWTTfwlcx-FakieEWaFEEdcelb7nau24hdKuLyz2KgAbGbbTCmcqprj0A>
X-ME-Proxy-Cause: dmFkZTGBoWet8Q/WI83Ln2g2R4eDjMRCpHAumwiymmSlEfU4jcvGOlCQTb0YBZFKhQieDl
    SSc20o45U9hlfdpim/2N+AfNUpWsdbCzASGqsQSA8uD6wzb1xW2+JqwwoBfWQm5X5PS9Ix
    jaLgwUFMRAmNZnT+Up+uG+oPepNwr4+wF6D085hm5B+FayD5mMgYPKHTZgY2jX53GeGzI1
    VhRNzlS2xeFRMlH5oNEeJIm0YRLEESQ0lS2Jqx2QWPLk4t6xRzU7IVkX+x2SThmMPD9a2g
    4ZBzWvjlXPdjbxIYfAvWX/dLJDNySEqlr2XTm65q11MpL8trmJYsIv8rLMFgjpxlysO3gd
    EQg5ZqxdJR1/ud0fDQ4k0YKmUSUBY+j6z/aB2DazQ6upDWMpLtZr6qNCxG76H6Io+aqUqH
    8ybWG5Pbv8QJSM9a9kTtq81hW8MKnJHm3UjHjluRHPblup61ptB4xUEsLjv7qy8NYKnSw9
    hEbJyiImeDnrFXIbGWxtHDxJ6gO+tMe+NZezsPQ2MTtEd+wsiwYRrwQXXYeemibRN+ulno
    8W5OlmSYtsXVcstFGjVmKFr3ALIjjxfgbHPPLYP1BtfBm3pAxScwHOYaBshKluQrYvT3uj
    S6QSaJbkYkjuJItCKFLFlib1WOopKu2M1PzaTc/iO37ZQjKGruPGYH20RYiw
X-ME-Proxy: <xmx:Zooga1uf9BPEdZ40MSkSp9Z-Z-R5TIhnK3eBamu57LUfu3-E6gazJQ>
    <xmx:Zooga37ReMXk-0NSeKGRDT7B3N2TOFkVoOCTM1wCLxNuoo5-eAOXoA>
    <xmx:Zooga4W0ZlMW9Zoe86DnSzCOg5QmDHdVlHQ6zWqQqoj1hCy07J2XVQ>
    <xmx:Zoogax9ucRGzy5unB-UWCs4aNyWNRrlmT4nSrNHzAmqpjqjFnvZtHg>
    <xmx:Zooga86p72gjfztYykfkJ42_9ppBgDn7QJRDSOM5kaF9afcxOKkyoHkw>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 14 Dec 2026 19:31:34 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: "Alessio Attilio via GitGitGadget" <gitgitgadget@gmail.com>
Cc: git@vger.kernel.org,  Alessio Attilio <attilio.alessio@protonmail.com>
Subject: Re: [PATCH 2/4] submodule: extract
 get_gitmodules_section_for_path() helper
In-Reply-To: <7466346f53b3f12095b8bb5f41a3fdff14e754f1.1797243932.git.gitgitgadget@gmail.com>
	(Alessio Attilio via GitGitGadget's message of "Mon, 14 Dec 2026
	10:25:30 +0000")
References: <pull.2365.git.1797243932.gitgitgadget@gmail.com>
	<7466346f53b3f12095b8bb5f41a3fdff14e754f1.1797243932.git.gitgitgadget@gmail.com>
Date: Tue, 15 Dec 2026 09:31:33 +0900
Message-ID: <xmqqcxr35qqi.fsf@gitster.g>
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

> +static int get_gitmodules_section_for_path(struct index_state *istate,
> +					 const char *path,
> +					 struct strbuf *sect)
> +{
> +	const struct submodule *submodule;
> +
> +	if (is_gitmodules_unmerged(istate))
> +		die(_("Cannot change unmerged .gitmodules, resolve merge conflicts first"));
> +
> +	submodule = submodule_from_path(the_repository, null_oid(the_hash_algo), path);
> +	if (!submodule || !submodule->name) {
> +		warning(_("Could not find section in .gitmodules where path=%s"), path);
> +		return -1;
> +	}
> +	strbuf_addf(sect, "submodule.%s", submodule->name);
> +	return 0;
> +}
> +

While this may preserve the behavior of remove_path_from_gitmodules(),
the behavior of get_gitmodules_section_for_path() is a bit awkward.  It
takes istate, yet only passes istate to is_gitmodules_unmerged(), and
then calls submodule_from_path(the_repository, null_oid(the_hash_algo),
path).  Don't you want that call to also honor the same istate?

submodule_from_path() invokes repo_read_gitmodules() which in turn calls
config_from_gitmodules() when repo->index is without higher stage
entries.  config_from_gitmodules() looks like

    if (repo->worktree) {
            file = repo_worktree_path(repo, GITMODULES_FILE);
            if (file_exists(file)) {
                    config_source.file = file;
            } else if (repo_get_oid(repo, GITMODULES_INDEX, &oid) >= 0 ||
                       repo_get_oid(repo, GITMODULES_HEAD, &oid) >= 0) {
                    config_source.blob = xstrdup(oid_to_hex(&oid));
            } ...
    }

Most notably, it (1) is a no-op if there is no worktree, and (2) uses
'.gitmodules' from the working tree, if it exists.  IOW, when your
working tree has a '.gitmodules' file, your istate is ignored, and the
working tree file is used to populate the_repository->submodule_cache
instead.  When repo->worktree is NULL, nothing is read.

Wouldn't that cause trouble in later patches if you want to operate
purely on istate without relying on what is in the working tree?
