Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.156
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796648771;
	b=w/qymBrhgOCEP2T9JXLGBiyc9JiWChvzUDzPkYhe7eB7MACMU1Br5cNx3Jdlvnvakhxw
	 OBNs63/btd/w4gFp0ldszuKaJ1uIOjodO8sdrdvCfWJ/Yc9GjivKsno9oJ/Qwwk76/WaK
	 jzRTyU923S8Ki1Chh5rNOHG9XWy1gWyTjp+14N4Ntt9sVDHnE0Kzn0yE6Y96YjnJswhDd
	 OLqgy4CFYp8m3Ij2lHZedMA1QoGqj+nnMCvfcKSGrw0jlhfwF4gABPhq1gWaLXPcCAgUM
	 y30N5EMUjK39KtXoSxYKOE8yhmLd8Nhkry6+zVSmrRWVgzLQqsMik1ijv+PLc4DOiiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796648771;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:User-Agent:MIME-Version:
	 Content-Type;
	bh=r+UTx27D015kq+f1iGn2qkMDuhlDv97yegI/eB8k3cY=;
	b=1PjOeVaVqeGHDc/kKI6x/GybJ7/XGep9gifrJQo93jy+Vn+tPKdA+OD3zmm42FYueYaB
	 xA2udRjPXRB+71RVa1Mt2qV+b1tapVAEe38HH/eiKYkHMlbC6y5YtVSBSFQSzG+qhXACo
	 eQU4itEurtcpNANqU64wWKAHa1Vk4Bes+AEr4W5tXfYLfi6+csJK2XZNz/SQrAtrtuIfo
	 42dtK3HbPsMLv8ulxhG23AjhdMMmFRFxxdrI+09QhwIG9b9CEwvfCPzubUfiKC6HUeaqq
	 2KhVX/NZ7e3VoJV8Alh++ENYtzibBBw3Z+HEBcNHtZ5GgxbvDTawDcdmbwWj4wiQ5eA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=eBue2QWW;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b="p/iwTcAp";
	arc=none smtp.remote-ip=103.168.172.156
Received: from fhigh-a5-smtp.messagingengine.com (fhigh-a5-smtp.messagingengine.com [103.168.172.156])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEDD9606A324
	for <git@vger.kernel.org>; Mon,  7 Dec 2026 13:06:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DEDD9606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=eBue2QWW;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=p/iwTcAp
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailfhigh.phl.internal (Postfix) with ESMTP id ECCD314000A2
	for <git@vger.kernel.org>; Mon,  7 Dec 2026 08:06:09 -0500 (EST)
Received: from phl-frontend-02 ([10.202.2.161])
  by phl-compute-02.internal (MEProxy); Mon, 07 Dec 2026 08:06:09 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:message-id:mime-version:reply-to:subject:subject:to:to; s=fm3;
	 t=1796648769; x=1796735169; bh=r+UTx27D015kq+f1iGn2qkMDuhlDv97y
	egI/eB8k3cY=; b=eBue2QWW38rpAX4qSL1HD7qy8BiPOiKh/3M6mNBYaug4vaHe
	+bA489lbSdQ3BeHblK1NiieURGuLlWbGqnxYzlK6aNsKOtD38Me9B2pxA/eXDeae
	QlkS+i0GFAUMcCBrLVUyv2DgoV7pbsOoGpCS2Lp+Ix88+6GeE8wmpk8XSz0ANIoz
	uBVXK8Wd7n0hUhG94MmhttFDAC9cLvy9o/a1FgG1QwfitT1QBy93DtD6JWpG5TOm
	6yCUB66KRL/zWt7tVvfhKwz+FKCrRh6mRDrm7/ySb/8cGhZIcCXHy/NIjDSvszd/
	8HLWVtREWQpH7dDNnhKdqRFP2h6hhyw5lJrTTA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:message-id
	:mime-version:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796648769; x=
	1796735169; bh=r+UTx27D015kq+f1iGn2qkMDuhlDv97yegI/eB8k3cY=; b=p
	/iwTcAp4PxQYU8ejU2bngFMhqFtUw4uT16pnO4HPemX7ZfM8J/LAB9DDyWha0mIZ
	IHFn9LFdcveJKIZcCq2gqLAI/1Nnbby2O9rCJBd+QO8PM+Evr/eKwlpiqbKp7PJv
	Beda5scwM+FtQoOfuH8tYnUYIxktljX3qKae/qyHLrrh0xholvvN/JY8qtq+f1LU
	3MkVE6ZYizFhlNgnn0Fg6qeYvGDmywP23ASA9PFosy19f1ye5prRReyJcltjldez
	ZB16rT6w2E2ZoCezXI2HSMppdJzJnmBIWoCM9j7D8Bd6vMBM7RAhrxGYDz91K9mp
	KiTGOm5qTSdEZx+JpPXXw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796648769; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:UtXmlxewyhQ9WPotx6Q8HJZJAYLVsRlHlKpofpX0uY6s/m5
	n1Yk9felt6GlR/bdONH33XoIOYnEQiMwuLrumD8G70rZAWE/lRLvBJw8EuGFOmeu
	IXbAJLnOP/3dqr39fygnTxES/z75YtOJCqcc3LF9vuQvhc776dmJU3BhuEbnQgyO
	tNLsqcmGEn9PyxmllKjtzHNmxzIB/nwcX6ilB57pv5WeNI+5bmFXkY2N7q+md5sQ
	ivDmkgj+CZj/jj0ze5qpoBHsDXBQqPZFro0u6IQ4TJjjDm67ic7y/+gDyCrHsWYP
	4EJJnX+ldM+gyUsyvpiE9n4JMEBXF1wHhI5c5Rg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=10;
	hn=cc,content-type,date,feedback-id,from,message-id,
	mime-version,subject,to,user-agent;
Message-Instance: m=1; h=sha256:qBfsPaIERj4q2tNsflt+z1lMFnj2iquLs+4JxyxRnqs=:ItdIJBlTihyrRi25dDHlKeiK8PtSTBvW8BuoksbBg+c=;
X-ME-Sender: <xms:Qa8Waz4C0FBsxdY_3mtZN4p-AUBEW1TvrslIkVzPO4_LwdfnhSbiwg>
    <xme:Qa8WawWgjtFeKm8iZMBNoMI13-aPo-ikEVIwWbhwAwXigFZPesIH99iJCxEFlZdXY
    1p72UJQP8Veb1xvJchvoRCe2Fe-LiFx4swOqCazn9qEUD3M34bynXQ>
X-ME-Received: <xmr:Qa8Wa32omGxNQOong0ZnRBQDZnTMA18MFWVynD89-iVuz3Fcx8bJw_5jTPitHlKMQqjGlHsUw5fwd3-M0OEhhgh80t__AVAzdD-m>
X-ME-Proxy-Cause: dmFkZTEs7UcReHlsFt2UVLFIrnFs6qVNAsGMFR9Fx08ujUF9gc2yfgoZs7NSXMVXqOGxEX
    4TogHC08/iPjThK2VAe8xel3b+FUNoiokzbbh9EYmdRhBuT9UU8ZAGkyevrs3E8KkY0CTP
    CUJ9u3xW+RJaMRRs6TD0lQvNE4V4LMqg5Zfl00NtgD+3fa/g5hMGueQJI8tbQAhI+zW12S
    Pit1PRIAW+DaUn1oMWP7lac8Io+YDCxGS79OYQRh0na2rgsDcKQN6nzT9iXkaB5roMIuYu
    tC1/8fq6g2DzfocG36k7YakZxlOd2VDNKO0ZtAOJDrAXR+/LNHBBqarwWGsQz7MkFVB+Kn
    tc/LjR8KZfbg7OYIDKvhdirQZy+eoNbhmm7PPz7i6m+q0bBqy58N2GUsd8wCnyJlGZEMO/
    FPkUrBfaOHiDIaM9r1amil1pkmBD8FMgyboceSU4KI0K+GPdS35QieY8rdBwE1MhXlnEJY
    YKcWQlfDvUnnJshIwJUzKWPZxWc2wyieCOmuSR4Ya5OGLwtcW/i0R8hYow5GiyVT6BvrRZ
    7uaiIaknMi1gPllTzToc4bOZ3oS896Z2MHdvyQTU0er0CicbdR+jCgOHVi6DBl3loII14H
    k6MvZ/AnaevvqPHyrdS92R+cnyNH616HXA5bN+stgOjwdZQf3r/pOhOO4dRg
X-ME-Proxy: <xmx:Qa8Wa92OZgY3JrNsKztL7e14UuckTKfyDeNTT18gaS_yn5U9A54wkw>
    <xmx:Qa8Wa6_dIqJ-mwa5qHr-Ui0JYCMeFzsRWoNSxgKxV-SGZuzW3JH1Qw>
    <xmx:Qa8Wa60e6YW0EhuMBGBx6IzRmRDCj2dTJKXwXJGFJj4htnm4Vfhwtg>
    <xmx:Qa8Wa3-HIDELhulOsz8dQJn0_UspTeFciQ3eICbm2rgiKIt9J2poKw>
    <xmx:Qa8Wa4WiHR_mGuJuQ5gryuJ4TpVLKNCq5bljgyZyLH4eAJ_BrRh1giFd>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 7 Dec 2026 08:06:09 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: git@vger.kernel.org
Cc: Elia Pinto <gitter.spiros@gmail.com>
Subject: t1600 long test seems to have been broken for quite some time
Date: Mon, 07 Dec 2026 22:06:08 +0900
Message-ID: <xmqqy0a144vz.fsf@gitster.g>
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

When t1600-index.sh is run with GIT_TEST_LONG=true set, it fails with
some tests.

--- expect-overlong     2026-12-07 12:53:26.707855134 +0000
+++ err 2026-12-07 12:53:29.355848370 +0000
@@ -1 +1 @@
-fatal: index entry path is too long (4294967298 bytes)
+fatal: malformed mode in tree entry
not ok 13 - checkout rejects a path before its length is truncated


It seems that the breakage happened some time ago, before I went
offline.  Bisection (along the first parent chain) took me to this
merge:

8dc1ea09b51fcdf60024da8d5d237eaaf6824738 is the first 'bad' commit
commit 8dc1ea09b51fcdf60024da8d5d237eaaf6824738
Merge: 42bb272ee9 a842e3ad3e
Author: Junio C Hamano <gitster@pobox.com>
Date:   Sun Nov 29 11:32:55 2026 -0800

    Merge branch 'ep/tree-walk-size-t'
    
    A few API around a tree object have been upgraded to use size_t
    instead of unsigned long to express its size.
    
    * ep/tree-walk-size-t:
      tree: use size_t for the size of parsed trees
      tree-walk: use size_t for the size of tree buffers

 tree-walk.c | 14 +++++++-------
 tree-walk.h |  6 +++---
 tree.c      |  2 +-
 tree.h      |  4 ++--
 4 files changed, 13 insertions(+), 13 deletions(-)
bisect found first 'bad' commit



And the tip of the topic merged was this one.

commit a842e3ad3e261cae85963a15b3d1ee02dc66e69c
Author: Elia Pinto <gitter.spiros@gmail.com>
Date:   Fri Oct 30 11:58:23 2026 +0100

    tree: use size_t for the size of parsed trees
    
    struct tree stores the size of its buffer in an "unsigned long", which
    is only 32 bits wide on Windows, and parse_tree_buffer() takes it as
    such, although repo_parse_tree_gently() gets it from odb_read_object()
    as a size_t. Callers then pass tree->size to init_tree_desc(), so with
    the previous commit a tree of 4GiB or more is still truncated on
    Windows before it gets there.
    
    Use size_t for both. parse_object_buffer() still hands an "unsigned
    long" size to parse_tree_buffer(); it is shared with the other object
    types and is left for a later change.
    
    Signed-off-by: Elia Pinto <gitter.spiros@gmail.com>
    Signed-off-by: Junio C Hamano <gitster@pobox.com>

Notes (amlog):
    Message-Id: <0b1d1c5668c89e3329e246d787ec80a161bd1dac.1793357680.git.gitter.spiros@gmail.com>


It seems that using GIT_TEST_DEFAULT_HASH=sha1 and
GIT_TEST_DEFAULT_HASH=sha256 makes no difference.

https://github.com/git/git/actions/runs/47762238399/job/146439233891
https://github.com/git/git/actions/runs/47762238399/job/146439234071


I have no time to chase this down before tagging -rc1, so I'll leave it
broken for now X-<.  Help is appreciated.
