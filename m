Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.147
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796367230;
	b=htllVBVvZ6J+a+OJGEZ6U4gy9Y1lJyIQZ8irMUdo+YmdZwMfPIJ/ksHZIxLtHRLOTSNx
	 aXv50Jm8cNCHpCNEBxF4tG//VaE8KkPexqXEBfzMqkWxgwQ84N+hiEKNi/v7mNA2fmAXa
	 jrPkbm/gSZPcAwpbAmhpfsYY6bolwSdMin4uL3A0w2PLg59Y9ApttpLlclUioggqt6NXR
	 1Y942a6BK+vxg9g6FZ+cXzO3gaAcBLLLZiNRYAHU7RzEoIfnK2qsp0ee/eEyAFUQfw0Rn
	 OQeEIJrNn0aZrwhA8imJ/g6vs/fr94CGrZf8Tkh4wnALtyDtITDeOSdUYipa/HjqYiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796367230;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:
	 In-Reply-To:References:To:Cc:X-Mailer;
	bh=GJO5osoLtUfalHA21tO7F+bzszF+kBxHGxP8XaxPrE4=;
	b=TQh32Iy/Zk9UI7De1dbpvjknmveZWivVdd1jvWgTT/qnAE3R//wo34+E5geAsH79SlC2
	 0EETdn7ruMphu9phKylaIT4z5iVa/N27I/QKcDva6gDETBG5I556XfDzpVCJ45V/URyXQ
	 V/0TcgAouNoWACQZlnaqQ/RNPjiNURs56sBlM+qaUhBmqh6QvNQe3ygTNKrVThXqJfnvJ
	 FVth9CwfJVriyLBtnrMB0opgFdqCxCiJh3Zd/Vkp1DO4rpcIn/94IfBaCoSSTE5T1TFen
	 Qt9MJcqKnQeSzJZqi1GdUXYpANkmw5fvLdaPYog4xewefCVYY6QRf88Vi17aoqRr7AQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm3 header.b=wOqKeRlU;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=og+ZQ1Tn;
	arc=none smtp.remote-ip=202.12.124.147
Received: from fout-b4-smtp.messagingengine.com (fout-b4-smtp.messagingengine.com [202.12.124.147])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2097E606A322
	for <git@vger.kernel.org>; Fri,  4 Dec 2026 06:53:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2097E606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm3 header.b=wOqKeRlU;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=og+ZQ1Tn
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfout.stl.internal (Postfix) with ESMTP id 382301D00135
	for <git@vger.kernel.org>; Fri,  4 Dec 2026 01:53:49 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-04.internal (MEProxy); Fri, 04 Dec 2026 01:53:49 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-transfer-encoding:content-type:content-type:date:date
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1796367228;
	 x=1796453628; bh=GJO5osoLtUfalHA21tO7F+bzszF+kBxHGxP8XaxPrE4=; b=
	wOqKeRlUAoUGTDL2ggEWIGrmIAKOIs7wbkwdRjUBVa27rjxTFvvjLooK3G1pnQ2l
	SknQ2ls21cuBkDqgCUj/FTD/9gseNYzokHCTs1uwdqbATUDmTAMDmMsUqSh4r9og
	R6HD8znRhooV2o3Vmfh/REr+GVCVI/A5ruSlAHbz44gjOMpi1ePZgB53jPwzN9MX
	iu0A2ELebvdWA/ZMxtbRtiL6d+p9wuA4C87hxKpAMNtpT6P0FAov81lPgIkpOX9O
	AtZDApw7Dqd26hF8r9g2RklLXL103TkaTIVJXaKaly5VcRwyTTr5xZ41Scp81Ndi
	1NNfhvVcMoUYL1lAWflTqw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796367228; x=
	1796453628; bh=GJO5osoLtUfalHA21tO7F+bzszF+kBxHGxP8XaxPrE4=; b=o
	g+ZQ1TnYdGQxii4TaeANa/bwwSPY7H5/QthNVVXApGACoskb6i8a261eZBz7tBfQ
	Q9SNpvygewbdp0JRxgd7f9AHFSkl3bwvkXbJCTnfw2/4eOG7IOb+zhbKOoSyVFTg
	7P6boy780Me5DkaSgeU44OexoI2I0jmdHleNUnOKgX6PH6cTlIO0YN7XKnHdAMH3
	7CviJYeygEqRk2OFSWDJsx/iTdDbFtk9fbPb/7orK+zY1tjugb0xpvzHLSuOSX13
	uBMtbuMpJIs3mNcfQTPJ8xRp5UMOg60MT637qZAYztfHj/rHwvEB5aAiO7GHwwwQ
	8Yo/jejifwPE6VKs86qiA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796367228; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:v/HDD/4ocETsLsO3YbIFpggZEIpxA6VKQgwQg5Eq5kZ5CeF
	XLcbpOh/5fujJQS131vHDMjTaqRwZrqPPxRJkBDUlBd3th1xLfOYaoZp4/aCySau
	8DmCVDOR5P6kK3RctWicZo24t3XsENCKOSXlh+Joa4HalyE5fKGVO/Bm+q3Se5Oa
	ElwJ2N9XPT19UiV3D1xA+hlE7G2dcU0zgQPOupKRP/7C3VNpZIgtbLiPGrDfekhb
	64BP3GgbFhHXHerksrsZqDTstxhuq5tgXEwQh28ldipHv32s2R+5QGIrzWhd0B0y
	DPH249L+ty5FGY5j81N1aYa/7DbFcSd78HW9b3w==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:2jX4zv7ZhydQEDTR9cIRqpTmE7oqBSpcIO+Oz8WEcrk=:fXcsiUnwEVs8wjq5Vb2V+9cV4fUFNMOZqbWZzbmQKcQ=;
X-ME-Sender: <xms:fGMSa838LjCfewrJJJUIUwMUd4f4WbLiNd4KDtYasDanQeV434VSVA>
    <xme:fGMSa-GRTPH7WGOaDLRKp61ldQ4X2Ns4eJsXXwNr0E6FBQSbpBmLJGUbztXluwYGB
    x9JtbhW_aNtxeEGOGI1IBDDpL_9f1ctWKNdxcw1_K23VgU9PrG5RI99>
X-ME-Received: <xmr:fGMSa55QAJDX8rcASaAQvx3j78s2qs0R2hAZ0IyDrkQFrSdeTui_zi4tS1Tt7DOqmf8BjQ>
X-ME-Proxy-Cause: dmFkZTG2G73bEWaJ7ELKV317w4lyZMcQNtTo64O5MQwpMI+mFlQrKahUNnzNVT5t6pqlI8
    ThOQbRfOBeDfBg/5f0gMwBdKgl8aNoxBPTvNYdnGbceGOBd72bnrCYf3O2jZKyLg8G61VE
    t1XC6uRj4Iy0cONE4KuCZ5VienootAB1XTDFJKQ2WkKEnOTixlStYmnKFYaWkDN8YOTKas
    XPXqWInADqBhB89yg+kk9vK5whzd+7f3JoCr22zWERTKImEuDoFZF8qk97hqGhKbsZ+Rn8
    Rxelvq7Qahas0NwuO/B8jTFAYZYaXCDakOBtd1CCjGkAahr3yEFKpqmpADANs5k0irAUSZ
    TZi+sizxLDLBCYthx/nWt9qzRECrp26xqA243Gz6RRiIDHFrxglWMGNiwRFsr+OGvqc0tp
    qpEM+pKBfkHcBR7jYHIqFdqESd8/fju3l8Ib3tCh8rImYa4ll8fSjnL0YBj5z8BHk7xstn
    GERy3XxYTOEWui7ul1chmqzuhOcWbhPVAjbab4LIrk8Gr2gSWuwi2/0GPvfgiISXILBAwz
    6pOIY40gp72+ABvvp561yzW9JLIMcMRwWsFAP04yYyURrl9Uvs5Xbbdn5QsFeJ4DPElDFG
    3Qi2VSJSIM1uh6W3piY4yXo0Yd4KVmfYMzQd/jvuDpgIEkIkwaK9yL4sK/Fg
X-ME-Proxy: <xmx:fGMSa0tVWMfZ9GP1NOMGx40J6qc7MvSg0YDvQBA75qqiG2fiGoUPdw>
    <xmx:fGMSa67oopU1tKkSe1-tHY8g06gP6KFZ7i6IV3vlh9EKoCCYOEwMAQ>
    <xmx:fGMSa_WzZ8az_EbYY1lcrClq6ranNFWexwuBl_pksN7_8rLMC1f9Uw>
    <xmx:fGMSa8_QnIkOGxeIgtjUucYYz-6AnIvVszsOmfZpihu3ZecGpoLNig>
    <xmx:fGMSa1YolaB2s4tn7v3fGZqex9_QRdtbk_l_DNQyHzADvn5RwCwWaNPE>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Fri,
 4 Dec 2026 01:53:47 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id db0f98fb (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Fri, 4 Dec 2026 06:53:46 +0000 (UTC)
From: Patrick Steinhardt <ps@pks.im>
Subject: [PATCH v3 0/9] Introduce pluggable commit graphs (pt.1)
Date: Fri, 04 Dec 2026 07:53:35 +0100
Message-Id: <20261204-pks-odb-pluggable-commit-graphs-v3-0-85dafc8ce396@pks.im>
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/4WOyw6CMBREf4V07TV9EARX/odxUcotVIGSFhoN4
 d8tGI07lpPMnDMz8egMenJOZuIwGG9sH4M4JEQ1sq8RTBUz4ZRnjDEKw8ODrUoY2qmuZdkiKNt
 1ZoTayaHxgEWliuyUaiqRRMrgUJvnZrjePtlP5R3VuGLXRmP8aN1ruxDY2vvasl1bYEBB5kIrp
 jXNaX6Ji6PpyKoK/A/G968HHmGCaS5SJotC8B9sWZY3PpVkGSoBAAA=
X-Change-ID: 20261110-pks-odb-pluggable-commit-graphs-e9dc9674f0ae
In-Reply-To: <20261116-pks-odb-pluggable-commit-graphs-v1-0-a83fc1ff0808@pks.im>
References: <20261116-pks-odb-pluggable-commit-graphs-v1-0-a83fc1ff0808@pks.im>
To: git@vger.kernel.org
Cc: Junio C Hamano <gitster@pobox.com>, Justin Tobler <jltobler@gmail.com>, 
 Kaartic Sivaraam <kaartic.sivaraam@gmail.com>
X-Mailer: b4 0.15.2

Hi,

this patch series contains the first half of patches required to make
commit graphs pluggable. Originally it went all the way, but now that I
had to iterate a bit and add another patch on top I figured that it was
growing too long to be properly reviewable.

So I've split it up into two parts now, where the first half refactors
some existing interfaces for writing commit graphs. The split is
somewhat arbitrary, but I think the simplifications are sensible by
themselves. Later commits start to split out some functionality, and
those are less sensible as standalone commits.

This series is built on fbd2d1e765d (The 18th batch, 2026-11-09) with
ps/commit-graph-write-refactor at a9993c1000d (commit-graph: modernize
function names, 2026-11-04) merged into it.

Changes in v3:
  - Add two commits that refactor and extend our test helpers that read
    commit graphs. This allows us to more directly test that we really
    only load the expected number of graphs when some of the layers of a
    commit graph chain are corrupt.
  - Some polishing for `commit_graph_validate_chain()`, which has now
    been renamed to `commit_graph_finalize_chain()`.
  - Only compute mergeable and chainable layers when writing a split
    commit graph.
  - The usual commit message polishing.
  - Link to v2: https://patch.msgid.link/20261120-pks-odb-pluggable-commit-graphs-v2-0-31f2341a9932@pks.im

Changes in v2:
  - Add another commit on top that fixes verification of trailer hashes
    with commit graph chains.
  - Drop the second half of this patch series.
  - Link to v1: https://patch.msgid.link/20261116-pks-odb-pluggable-commit-graphs-v1-0-a83fc1ff0808@pks.im

Thanks!

Patrick

---
Patrick Steinhardt (9):
      t: deduplicate `graph_read_expect()` implementations
      t/helper: report number of layers in "read-graph"
      commit-graph: verify all trailer hashes against the chain file
      commit-graph: simplify linking commit graph chains
      commit-graph: simplify reading a single commit graph
      commit-graph: expose function to finalize a commit graph chain
      commit-graph: decide mergeable and chainable layers by depth
      commit-graph: introduce common exit for `write_commit_graph_file()`
      commit-graph: derive layer info from the passed-in chain

 builtin/commit-graph.c             |   2 +-
 commit-graph.c                     | 398 +++++++++++++++++++------------------
 commit-graph.h                     |  31 ++-
 t/helper/test-read-graph.c         |   9 +
 t/lib-commit-graph.sh              |  65 ++++--
 t/t4216-log-bloom.sh               |  15 +-
 t/t5318-commit-graph.sh            |  34 ++--
 t/t5324-split-commit-graph.sh      | 120 +++++------
 t/t5328-commit-graph-64bit-time.sh |  10 +-
 9 files changed, 363 insertions(+), 321 deletions(-)

Range-diff versus v2:

 -:  ----------- >  1:  bd7f499cba8 t: deduplicate `graph_read_expect()` implementations
 -:  ----------- >  2:  c50f264f7a1 t/helper: report number of layers in "read-graph"
 1:  e420db1d0b7 !  3:  2dd01b7463a commit-graph: verify all trailer hashes against the chain file
    @@ Commit message
         the topmost layer: there is nothing to link onto that layer, and hence
         we never verify it.
     
    -    Fix this by verifying each layer directly after loading it.
    +    Fix this by verifying each layer's trailer hash against the chain file.
     
         Note that this breaks two tests, which both implicitly rely on this old
         behaviour. Adapt those so that we observe the expected error and add two
    @@ t/t5324-split-commit-graph.sh: corrupt_file() {
     +	corrupt_file "$1" $(($(test_file_size "$1") - 7)) "corrupt"
     +}
     +
    -+test_expect_success PERL_TEST_HELPERS 'verify hashes along chain, even in shallow' '
    ++test_expect_success PERL_TEST_HELPERS 'verify --shallow detects corrupt tip layer' '
      	git clone --no-hardlinks . verify &&
      	(
      		cd verify &&
    @@ t/t5324-split-commit-graph.sh: test_expect_success 'warn on base graph chunk inc
     +	(
     +		cd tip-trailer &&
     +		test_line_count = 2 $graphdir/commit-graph-chain &&
    ++		graph_read_expect 5 -l 2 -c generation_data &&
    ++
     +		tip_file=$graphdir/graph-$(tail -n 1 $graphdir/commit-graph-chain).graph &&
     +		corrupt_trailer "$tip_file" &&
    ++		graph_read_expect 12 -c generation_data &&
    ++
     +		git -c core.commitGraph=false log >expect &&
     +		git -c core.commitGraph=true log >actual 2>err &&
     +		test_cmp expect actual &&
    -+		test_grep "commit-graph chain does not match" err
    ++		cat >expect <<-\EOF &&
    ++		warning: commit-graph chain does not match
    ++		warning: unable to find all commit-graph files
    ++		EOF
    ++		test_cmp expect err
     +	)
     +'
     +
 2:  76770a07b6a !  4:  24e85881c1e commit-graph: simplify linking commit graph chains
    @@ Commit message
         array of object IDs that we have read from the commit-graph chain file
         to `add_graph_to_chain()`.
     
    -    But the array of object IDs is redundant information: we have already
    -    loaded and linked the base layers, and as part of that we have stored
    -    their respective hashes in the structure itself. Consequently, we can
    -    already derive the hashes by walking the chain of base layers.
    +    But the array of object IDs is redundant information: starting with the
    +    preceding commit we already verify that the hash of the layer matches
    +    the hash in the chain file. And consequently, we can derive the hashes
    +    by walking the chain of base layers.
     
         Refactor the function to only take the new tip and base layers as input
         and derive all the other information ad-hoc and make the function
 3:  b078e3ad5e9 =  5:  7008168e69d commit-graph: simplify reading a single commit graph
 4:  d1eceb01a42 !  6:  ddf60c2fdf5 commit-graph: expose function to validate a commit graph chain
    @@ Metadata
     Author: Patrick Steinhardt <ps@pks.im>
     
      ## Commit message ##
    -    commit-graph: expose function to validate a commit graph chain
    +    commit-graph: expose function to finalize a commit graph chain
     
         When we have loaded a commit graph chain we need to validate whether all
         of its layers have been written with compatible settings. If that's not
    @@ Commit message
     
         In a subsequent commit we'll move loading of commit graphs into the
         object database backend, and consequently the backend will have to
    -    perform this validation. Expose this functionality to prepare for this.
    +    perform this step. Expose this functionality to prepare for this.
     
         Signed-off-by: Patrick Steinhardt <ps@pks.im>
     
    @@ commit-graph.c: static void validate_mixed_bloom_settings(struct commit_graph *g
      	}
      }
      
    -+void commit_graph_validate_chain(struct commit_graph *g)
    ++void commit_graph_finalize_chain(struct commit_graph *g)
     +{
     +	validate_mixed_generation_chain(g);
     +	validate_mixed_bloom_settings(g);
    @@ commit-graph.c: struct commit_graph *load_commit_graph_chain_fd_st(struct object
      
     -	validate_mixed_generation_chain(graph_chain);
     -	validate_mixed_bloom_settings(graph_chain);
    -+	commit_graph_validate_chain(graph_chain);
    ++	commit_graph_finalize_chain(graph_chain);
      
      	fclose(fp);
      	strbuf_release(&line);
    @@ commit-graph.h: struct commit_graph *load_commit_graph_chain_fd_st(struct object
      			   struct commit_graph *base);
     +
     +/*
    -+ * Validate the chain of commit graph layers to ensure that all layers are
    -+ * compatible with one another. This may disable generation data and Bloom
    -+ * filters in case they aren't.
    ++ * Finalize a linked commit graph chain, where `g` is the tip of the chain.
    ++ * Must be called after all layers have been linked to check whether all layers
    ++ * of the chain are compatible with one another. If not, incompatible features
    ++ * will be disabled.
     + */
    -+void commit_graph_validate_chain(struct commit_graph *g);
    ++void commit_graph_finalize_chain(struct commit_graph *g);
    ++
      struct commit_graph *read_commit_graph_one(struct repository *repo,
      					   const char *dir);
      
 5:  bcd4d7390d7 !  7:  0dac1a6f2a7 commit-graph: decide mergeable and chainable layers by depth
    @@ Commit message
         layer and which layer the new one builds upon. This is decided on two
         simple rules:
     
    -      - A layer may be merged in case it is part of the same local object
    -        directory.
    +      - A layer may be merged into the new layer only if it is local,
    +        that is, it lives in the object directory we are writing to.
     
    -      - A layer may be added to the chain in case it is either a split
    -        commit graph layer, regardless of whether it is local or not. Or in
    -        case it is local, we may also add it to our chain in case it is a
    -        non-split commit graph, in which case we convert it to a split one.
    +      - A layer may be kept as a base of the new layer if it is a split
    +        commit-graph layer, whether it is local or comes from an
    +        alternate. A non-split commit-graph may also be kept, but only if
    +        it is local, because we have to convert it into a split layer
    +        first.
     
         These checks require us to know about where exactly these commit graphs
         are stored on disk as we compare directories of the respective files
    @@ commit-graph.c: struct write_commit_graph_context {
      	uint64_t progress_cnt;
      
      	char *base_graph_name;
    ++
    ++	/*
    ++	 * Number of topmost layers of the existing chain that may be merged
    ++	 * into the new layer, and that the new layer may be built on top of,
    ++	 * respectively.
    ++	 */
     +	size_t mergeable_layers;
     +	size_t chainable_layers;
    ++
      	int num_commit_graphs_before;
      	int num_commit_graphs_after;
      	char **commit_graph_filenames_before;
    @@ commit-graph.c: static void split_graph_merge_strategy(struct write_commit_graph
      
      	CALLOC_ARRAY(ctx->commit_graph_filenames_after, ctx->num_commit_graphs_after);
     @@ commit-graph.c: int commit_graph_write(struct repository *r,
    - 	struct oidset reachable_commits = OIDSET_INIT;
    - 	struct topo_level_slab topo_levels;
    - 	struct commit_graph *g;
    -+	bool mergeable = true;
    - 
    - 	if (!!opts->pack_indexes + !!opts->commits + !!(opts->flags & COMMIT_GRAPH_WRITE_REACHABLE) > 1)
    - 		BUG("attempting to write commit-graph with mutually incompatible options");
    -@@ commit-graph.c: int commit_graph_write(struct repository *r,
    - 	for (struct commit_graph *chain = g; chain; chain = chain->base_graph)
    - 		chain->topo_levels = &topo_levels;
    + 	bloom_settings.hash_version = bloom_settings.hash_version == 2 ? 2 : 1;
      
    -+	/*
    -+	 * We only consider merging layers that belong to our own object
    -+	 * directory. Furthermore, we can only chain on top of either:
    -+	 *
    -+	 *   - A split commit graph layer, regardless of whether or not it is
    -+	 *     local.
    -+	 *
    -+	 *   - A local non-split commit graph, in which case we'll convert that
    -+	 *     layer into a split commit graph layer.
    -+	 */
    -+	for (struct commit_graph *layer = g; layer; layer = layer->base_graph) {
    -+		char *path = get_commit_graph_filename(layer->dir);
    -+		bool is_split = !!strcmp(layer->filename, path);
    -+		bool is_local = !strcmp(layer->dir, ctx.dir);
    + 	if (ctx.opts->flags & COMMIT_GRAPH_WRITE_SPLIT) {
    +-		for (struct commit_graph *chain = g; chain; chain = chain->base_graph)
    ++		bool mergeable = true, chainable = true;
     +
    -+		free(path);
    ++		for (struct commit_graph *layer = g; layer; layer = layer->base_graph) {
    ++			char *path = get_commit_graph_filename(layer->dir);
    ++			bool is_split = !!strcmp(layer->filename, path);
    ++			bool is_local = !strcmp(layer->dir, ctx.dir);
     +
    -+		if (!is_local && !is_split)
    -+			break;
    -+		if (!is_local)
    -+			mergeable = false;
    ++			free(path);
     +
    -+		if (mergeable)
    -+			ctx.mergeable_layers++;
    -+		ctx.chainable_layers++;
    -+	}
    ++			/*
    ++			 * We only consider layers mergeable that belong to our
    ++			 * own object directory because we don't want to delete
    ++			 * them from an alternate.
    ++			 */
    ++			if (!is_local)
    ++				mergeable = false;
     +
    - 	if (opts->flags & COMMIT_GRAPH_WRITE_BLOOM_FILTERS)
    - 		ctx.changed_paths = 1;
    - 	if (!(opts->flags & COMMIT_GRAPH_NO_WRITE_BLOOM_FILTERS)) {
    ++			/*
    ++			 * All layers are chainable, except a non-split commit
    ++			 * graph part of an alternate because we would have to
    ++			 * convert that layer into a split commit graph layer.
    ++			 * And again, we don't want to touch an alternate.
    ++			 */
    ++			if (!is_local && !is_split)
    ++				chainable = false;
    ++
    ++			if (mergeable)
    ++				ctx.mergeable_layers++;
    ++			if (chainable)
    ++				ctx.chainable_layers++;
    + 			ctx.num_commit_graphs_before++;
    ++		}
    + 
    + 		if (ctx.num_commit_graphs_before) {
    + 			ALLOC_ARRAY(ctx.commit_graph_filenames_before, ctx.num_commit_graphs_before);
 6:  10b69fa3543 !  8:  b537a9d2044 commit-graph: introduce common exit for `write_commit_graph_file()`
    @@ Commit message
         this function that need to be cleaned up on exit.
     
         Prepare for this by introducing a common exit path now already, as that
    -    will make the diff a tiny bit easier to read.
    +    will make the diff a tiny bit easier to read. This also allows us to
    +    proactively delete the lockfile, which previously happened on process
    +    exit, only.
     
         Signed-off-by: Patrick Steinhardt <ps@pks.im>
     
 7:  3c6b02118a5 !  9:  373f44bb2b1 commit-graph: derive layer infos from the passed-in chain
    @@ Metadata
     Author: Patrick Steinhardt <ps@pks.im>
     
      ## Commit message ##
    -    commit-graph: derive layer infos from the passed-in chain
    +    commit-graph: derive layer info from the passed-in chain
     
         In addition to writing the new commit-graph layer, we also need to do a
         bit of bookkeeping when writing a split commit graph.
    @@ commit-graph.c: struct write_commit_graph_context {
      	uint64_t progress_cnt;
      
     -	char *base_graph_name;
    - 	size_t mergeable_layers;
    - 	size_t chainable_layers;
    +-
    + 	/*
    + 	 * Number of topmost layers of the existing chain that may be merged
    + 	 * into the new layer, and that the new layer may be built on top of,
    +@@ commit-graph.c: struct write_commit_graph_context {
    + 
      	int num_commit_graphs_before;
      	int num_commit_graphs_after;
     -	char **commit_graph_filenames_before;
    @@ commit-graph.c: static int write_commit_graph_file(struct write_commit_graph_con
     +		string_list_append(&chain_hashes, new_hash);
     +		for (chain = base; chain; chain = chain->base_graph)
     +			string_list_append(&chain_hashes, oid_to_hex(&chain->oid));
    - 
    --		free(ctx->commit_graph_filenames_after[ctx->num_commit_graphs_after - 2]);
    --		free(ctx->commit_graph_hash_after[ctx->num_commit_graphs_after - 2]);
    --		ctx->commit_graph_filenames_after[ctx->num_commit_graphs_after - 2] = new_base_name;
    --		ctx->commit_graph_hash_after[ctx->num_commit_graphs_after - 2] = new_base_hash;
    ++
     +		/*
     +		 * In case we have a non-split commit graph we need to convert
     +		 * it into the base layer of the new split commit graph by
    @@ commit-graph.c: static int write_commit_graph_file(struct write_commit_graph_con
     +				string_list_append(&kept, chain->filename);
     +		}
     +		string_list_append(&kept, new_path);
    -+
    + 
    +-		free(ctx->commit_graph_filenames_after[ctx->num_commit_graphs_after - 2]);
    +-		free(ctx->commit_graph_hash_after[ctx->num_commit_graphs_after - 2]);
    +-		ctx->commit_graph_filenames_after[ctx->num_commit_graphs_after - 2] = new_base_name;
    +-		ctx->commit_graph_hash_after[ctx->num_commit_graphs_after - 2] = new_base_hash;
     +		mark_commit_graphs(ctx->r->objects->commit_graph, base);
      	}
      
    @@ commit-graph.c: static void expire_commit_graphs(struct write_commit_graph_conte
      	strbuf_release(&path);
      }
     @@ commit-graph.c: int commit_graph_write(struct repository *r,
    - 		for (struct commit_graph *chain = g; chain; chain = chain->base_graph)
      			ctx.num_commit_graphs_before++;
    + 		}
      
     -		if (ctx.num_commit_graphs_before) {
     -			ALLOC_ARRAY(ctx.commit_graph_filenames_before, ctx.num_commit_graphs_before);

---
base-commit: 0c2ef2cc2023eab2fe8bc54d542fe4f93314f186
change-id: 20261110-pks-odb-pluggable-commit-graphs-e9dc9674f0ae

