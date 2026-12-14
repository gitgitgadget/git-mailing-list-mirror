Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.158
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797257605;
	b=XLqgDuZgk07vIm0vYIssJXYGlXBKmyp89ZQvQB47iFT4VdAtza9Qm8FRSJrw915yFTHR
	 slRSeZ53YHeqxCvOfBo8IiRtY7VZnkcYymFwc/Hil6gNMPMFhPVCptpuWNl79pu1H9LBk
	 kms2Zkc455YNU0WThRRZ53adYnykKGo4lfPGteTCsHwJTSfxb6kFr1Yl3a9ieHZop/OKO
	 VOUuLpXMvhnLORiEYTTObX1fvSOSljkT4ht/cwmfKsfi1/haAoQwzPpilp1hLthkIcb2M
	 htu8T0ZBc3ImVmot8+/pvh6IaSvdoTaUqowxkBJVJDagP6aFgku7Ue26u4/FjtB6e6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797257605;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:X-Change-ID:
	 In-Reply-To:References:To:Cc:X-Mailer;
	bh=6CrZ/MCWR8sFDx+ezRFESOBNK+WYaxboJJWL2RcP2Ow=;
	b=qIRvJAp7um4GacHj5Ti+hmizzAeCGDDpAEvJ2oau+evU24NGbn8t5kz2mbk5ITm2PzQw
	 oQ3DYcahgUw3l6N1yU32c+/m0en8jV6XsPzmE+08vOx6z7MrHybwjMB2sM2NHsNtPs6sk
	 Wh60RHJViZpzi/3+srCw28oOwaeRX52qZ702aaH00NCqzmEPWw0N8oepIOZmWA5RPRFfD
	 iuku9D09UHGSbgQga88CF2krEOf5kVtxC9YEyINBrVE6jQroT0zZIxxwwVDXoFUmNSA8F
	 uF5HwSoFizTsrpa+kGjdphY79+/+Ih0NE3zLUxnJRjhbMiStPRGISl/YbtZKPN5LzFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=f23UpiwW;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=MoGvxHPP;
	arc=none smtp.remote-ip=103.168.172.158
Received: from fhigh-a7-smtp.messagingengine.com (fhigh-a7-smtp.messagingengine.com [103.168.172.158])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D090606A330
	for <git@vger.kernel.org>; Mon, 14 Dec 2026 14:13:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D090606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=f23UpiwW;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=MoGvxHPP
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 93FD5140022D
	for <git@vger.kernel.org>; Mon, 14 Dec 2026 09:13:23 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-04.internal (MEProxy); Mon, 14 Dec 2026 09:13:23 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-transfer-encoding:content-type:content-type:date:date
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1797257603;
	 x=1797344003; bh=6CrZ/MCWR8sFDx+ezRFESOBNK+WYaxboJJWL2RcP2Ow=; b=
	f23UpiwWapgQq7NlagvlzcNQjFdEQ4CYjjEfaRLty44ARGRA1wtMmQGACGv6ajOo
	t6KLTOSIIGfA47Ubev6L+Ep8uRBWOttGttALbMs5ZzQMY2amPjZae841vd53GxrT
	SD5bzUlND/jg47gd+b+suxGM8wjQ1JsoAq2zNwqEUrRJov+V8GnE+bQD1bcO0UmT
	TFAceD2om/CfXOnOP3NrsSIe9KalQHo3s306fouc+2Rt1NdJgs1JAxPA1A0YcHb7
	Ob20NhZmDddLKx4kFRliDPh4qqLtyhXj+qt+EMbm2vmYHmlB3t4rWzYmtMM2WLVB
	Q0skUvXmxgCUP96FMsCwLA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797257603; x=
	1797344003; bh=6CrZ/MCWR8sFDx+ezRFESOBNK+WYaxboJJWL2RcP2Ow=; b=M
	oGvxHPPM/LGuIF9d/GsMgJVRUCjXGUfHVhOSDjv1JWX85I/6YnQW4K6Fi1YHNgO6
	k+S69yGkACOZRMwKPHD0WNYdhwRXwTsVaXhPNY5sby8efLdiwEbJdFfUAJpC4vxn
	4hHbN8piPXucXxKypK+YsQhH0+03C+iA0CMtmvjGF+fjPXJNX03KbD6hV3eM5bOZ
	/qnEmJbOzwwaDpHlJ/cmAleoBS8/XrO4CRm7yOirrDt9K8o7Nif6VSfKfNf4cayN
	A9sG+lLraRy9ylSA9QMoJ0XEHSJ+nAgxpljdR+UurfyW6jlHQ5QPQsWagUCvmiVG
	nhXJHAGEG2kQ/QTn+LwVg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797257603; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:rfAN8+RFkX7FAF9n0q9LxIK4wKKp6HHDHiiWqQij39PMZxt
	+e3rV6UIwP8I0cDfZj1cyn24SoN8XAqBGrzzOL+hUdXladcQp4RYa4RSfaj/a1cI
	soP/uDqCdWPZaT4gf/OAj50gahoeJgGGppcOVgfDYwcgHPk2RQ/5v7mx3Wl5xbfi
	Aer3AoiEGY1exIlCxq4rwFYLfFyBHIND62OUBijOU0y4fHQF3OKZtfKRl0R2EdE5
	zhJi9sFuxoTyyfYizRInpyxE8mTdOcJecKwDOxaLUhGmVMqk4RfhYFdIfaFoAbMc
	PqBBqwcX+XOgNk/w9uodE8+3gqSoCIqs9JwAbDQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:gts3aKxIvHs2lVDUh5t+2zFeP4wQZmjaP9FA9MWMwug=:nfXpUQVoRWOcRwgLm0CMnmVL7vwLxYMU7PYEjV3X4GU=;
X-ME-Sender: <xms:g_kfay2jpWA_QUrKk_QK1e5qONBgvlv5o9nuYb_DAC6_CWIbpq_z-w>
    <xme:g_kfa4wpDmK306ugDsHJQXw1eshW_vnwgRKP95hNitRWt1JX7p_ImgwSz5-ZCDUa3
    eDXF9vlVfzV7GNuaHR05aHsv5E5mg5tcaRSHxQHMhi67b5YtlwVtds>
X-ME-Received: <xmr:g_kfa0vTLndt-i7Xv2DbXqNLmVi8o1L34jqG6oUE2Sr2OSd5jNwFvA>
X-ME-Proxy-Cause: dmFkZTG1hcjXkt4uowXHbGiZIj2niUK7eCbIHJmKnceD/p/0ROH69IOLdzcyNGgr/LP8vz
    ZHQsJ55ct384HCgrDRrOIMWRa7YjTMbMHOG/Bf/IdkKhL1W6jJ/fssm25bFI1N7Z5fbJsS
    NIPmY1xnIGjbBUQROwXcRMxQ0UwCJFLclyUfPINwkWb3daIt0fG2qRIlDzl358CAg0Klyu
    k2Yfjqz56oF8kWZ3TaotcE4fRT+ymZ9VtprZxyyQbOTQ1NeATHsMSSfOMu1ntn1JdU9lFD
    NsHMAK+kvaP2K7EGLIRY4VlOD52BGZoetJHq5g8IYxfQ9nFEwheMxrceigwnSnaZbimKOL
    otNcphfjU/+5lUtj/c4RLivhjNttb+OBUxoufKcan+0rx7ojYLO3Gh0898CxfCSyGRzQ2Q
    cyxJ2qlBbSUJBKrCh3QYFP5NBURPs9bCLhmjCmabnsX10wLqMBktkM5CHQYIsDjlYybMUO
    4jqboU1x1LVVxg6X494Z5x3tO+xKTvXf7jUIhPL10PBHB6XXut8AP439tZ8dNe1UgnduGX
    9huAW2tyzUsiJHtRf++UtpxNwjDGHEBgsbBHVpsz6+ep5+npGsy/JrVPdA6aZut4h47MoV
    JPyb5ogH127G51yfsvT01LJ1yHiAGfaEPc+2iiu4kgqiHBDbEuzTN7i79wXw
X-ME-Proxy: <xmx:g_kfa6zI1oedV6Mv8OOTkrAUfMFqFDpkjOO0yNefivoIpNvZnhx0Fg>
    <xmx:g_kfa3DIw1vMldZuN2lEUcpkHe-NIUUxhcxDBGBib0WvwA0IBTyVJQ>
    <xmx:g_kfa4cW4W44V9nIM72_Tzqe_DJ3VErgoB4sofMjv5f6xw3aIUmzXw>
    <xmx:g_kfaxlYkFT51t3rDaQVGZo1vZm0gpoFVFxhfEvQpAfT36mX_zRQLA>
    <xmx:g_kfa7Tz6KMlkJR-sCMoprBzZy42O_JTnu2xSMJPAkgHwZxTjGOj1OvZ>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 14 Dec 2026 09:13:22 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id 4e828bd7 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Mon, 14 Dec 2026 14:13:19 +0000 (UTC)
From: Patrick Steinhardt <ps@pks.im>
Date: Mon, 14 Dec 2026 15:13:07 +0100
Subject: [PATCH v4] pack-objects: handle missing objects when excluding
 promisor objects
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
Message-Id: <20261214-b4-pks-pack-objects-repack-links-with-missing-objects-v4-1-da40a079ad3f@pks.im>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/52PzW7CQAyEXwXtGVfZHwjh1PeoetgkXmIgP1qna
 SuUd683FdBecxhLI4/8jW+KMRKyOm5uKuJETH0nxm03qmp8d0KgWrwymdlrEZQOhgvD4KsL9OU
 Zq5Eh4mKv1Mnmk8YGWmKm7vRIlN4VNQYUaSW3h4iBvhbu2/uv548lm2Ap0RCPffxeik065e4d8
 pUdJg0awi4LRbbfaZO7VznyQq1KBSbzRMhYizCCMNbXzhc+P1j8h7B/Eau/sAnh0IXa2+CL7IG
 Y5/kHbB9Lts8BAAA=
X-Change-ID: 20261026-b4-pks-pack-objects-repack-links-with-missing-objects-ba49defedef1
In-Reply-To: <20261027-b4-pks-pack-objects-repack-links-with-missing-objects-v1-1-f50f90651274@pks.im>
References: <20261027-b4-pks-pack-objects-repack-links-with-missing-objects-v1-1-f50f90651274@pks.im>
To: git@vger.kernel.org
Cc: Daniel Zoghalchali <daniel@latchkey.dev>, 
 "Mark C. Chu-Carroll" <markchucarroll@fastmail.com>, 
 Junio C Hamano <gitster@pobox.com>, 
 Alessio Attilio <attilio.alessio@protonmail.com>, 
 Kaartic Sivaraam <kaartic.sivaraam@gmail.com>
X-Mailer: b4 0.15.2

In a partial clone Git tries to maintain two different sets of objects:
promisor objects (which are those we have received from a promisor
remote, and which may not be fully connected), and non-promisor objects
(including any locally created objects). The goal is that promisor
objects should never reference non-promisor objects as the "promisor"
property is contagious, where a promisor implicitly means that any of
its referenced objects are promisor objects, too.

So when git-index-pack(1) indexes a packfile from a promisor remote, and
that packfile has objects that refer to non-promisor objects, then it
tries to reinstate that partition by executing `git pack-objects
--exclude-promisor-objects-best-effort`. That command packs local,
non-promisor objects that become reachable from a promisor object into a
new promisor pack. This best-effort mode tries to exclude promisor
objects by using an `is_not_in_promisor_pack_obj()` callback for the
rev-walk: for every object that we see, we check whether it's part of a
promisor pack. And if it is, we exclude that object.

But in a partial clone we may fail to find some of the objects during
the object walk. The callback only stops us from walking into the
parents of a commit that lives in a promisor pack, but the commit itself
is still yielded, and `traverse_commit_list()` then queues its root
tree. And in a repository that was cloned with a "tree:0" filter that
tree does not exist, so `is_not_in_promisor_pack_obj()` fails to read it
and Git would `BUG()`:

    BUG: builtin/pack-objects.c:5088: should_include_obj should only be called on existing objects
    error: pack-objects died of signal 6
    fatal: could not finish pack-objects to repack local links
    fatal: index-pack failed

This bug can trigger in situations where we have e.g. a combination of
shallow and partial clones, and that bug has existed ever since we
introduced the logic in c08589efdc5 (index-pack: repack local links into
promisor packs, 2024-11-01).

But more recently, in d43b9acb05b (setup: unify setup of shallow file,
2026-07-07) we have introduced another case where it can occur. With
this change, Git now propagates the "--shallow-file" option to child
processes via GIT_SHALLOW_FILE. But when unshallowing or deepening a
repository we'd pass "--shallow-file=" to `git index-pack --promisor`,
and thus we'd now also propagate that environment variable to `git
pack-objects --exclude-promisor-objects-best-effort`. And as that asks
it to ignore the shallow boundary we may eventually try to read beyond
the shallow boundary and hit the missing tree of a promisor commit.

While we could stop propagating the environment variable to the child
process that would not help us to fix the first case. And besides, all
other global Git options also propagate to child processes in the same
way, so it feels wrong to behave differently here.

Instead, we can simply observe the fact that a missing object cannot be
a local non-promisor object by definition, and hence there is nothing
for us to pack in that case. So instead of calling `BUG()`, we should
rather just skip such objects. And coincidentally, that's also what
`repack_local_links()` (which invokes git-pack-objects(1) with
"--exclude-promisor-objects-best-effort") already does.

While at it, also pass `OBJECT_INFO_SKIP_FETCH_OBJECT` to not backfill
such missing objects. This flag is redundant in practice as we already
set `repo->fetch_if_missing = 0` when excluding promisor objects, but it
helps to clarify that we are indeed happy with missing objects.

Reported-by: Daniel Zoghalchali <daniel@latchkey.dev>
Signed-off-by: Patrick Steinhardt <ps@pks.im>
---
Hi,

this patch fixes the issue reported in [1]. Thanks!

Changes in v4:
  - Detect corrupt objects.
  - Improve test setup.
  - Link to v3: https://patch.msgid.link/20261207-b4-pks-pack-objects-repack-links-with-missing-objects-v3-1-24e4fda3fa90@pks.im

Changes in v3:
  - Document a bit better why we exclude missing objects.
  - Link to v2: https://patch.msgid.link/20261202-b4-pks-pack-objects-repack-links-with-missing-objects-v2-1-23ad4a9a783e@pks.im

Changes in v2:
  - Clarify commit message.
  - Add `OBJECT_INFO_SKIP_FETCH_OBJECT` while at it to be explicit.
  - Link to v1: https://patch.msgid.link/20261027-b4-pks-pack-objects-repack-links-with-missing-objects-v1-1-f50f90651274@pks.im

Patrick

[1]: <CAJwQ=KQynymg4CJOLkyebACYVQa+LhXB2UifniTASkLyArWejA@mail.gmail.com>
---
 builtin/pack-objects.c   | 19 +++++++++++++++---
 t/t5616-partial-clone.sh | 51 ++++++++++++++++++++++++++++++++++++++++++++++++
 2 files changed, 67 insertions(+), 3 deletions(-)

diff --git a/builtin/pack-objects.c b/builtin/pack-objects.c
index ca3a891dfbc..44bdd3dcf4b 100644
--- a/builtin/pack-objects.c
+++ b/builtin/pack-objects.c
@@ -5084,9 +5084,22 @@ static int is_not_in_promisor_pack_obj(struct object *obj, void *data UNUSED)
 		.source_infop = &source_info,
 	};
 
-	if (odb_read_object_info_extended(the_repository->objects, &obj->oid, &info, 0))
-		BUG("should_include_obj should only be called on existing objects");
-	return source_info.source->type != ODB_SOURCE_PACKED || !source_info.u.packed.pack->pack_promisor;
+	switch (odb_read_object_info_extended(the_repository->objects, &obj->oid, &info,
+					      OBJECT_INFO_SKIP_FETCH_OBJECT)) {
+	case 0:
+		return source_info.source->type != ODB_SOURCE_PACKED ||
+			!source_info.u.packed.pack->pack_promisor;
+	case ODB_READ_NOT_FOUND:
+		/*
+		 * When an object cannot be found we treat it the same as a
+		 * promisor object and exclude it from the pack. It's likely to
+		 * be present in the promisor remote, and we cannot pack a
+		 * missing object anyway.
+		 */
+		return 0;
+	default:
+		die(_("could not read object %s"), oid_to_hex(&obj->oid));
+	}
 }
 
 static int is_not_in_promisor_pack(struct commit *commit, void *data) {
diff --git a/t/t5616-partial-clone.sh b/t/t5616-partial-clone.sh
index 7cc6f58a31f..8247fa7a5b1 100755
--- a/t/t5616-partial-clone.sh
+++ b/t/t5616-partial-clone.sh
@@ -747,6 +747,57 @@ test_expect_success 'after fetching descendants of non-promisor commits, gc work
 	git -C partial gc --prune=now
 '
 
+setup_shallow_clone () {
+	test_when_finished "rm -rf source target" &&
+
+	git init source &&
+	test_commit_bulk -C source 4 &&
+	git -C source config set uploadpack.allowFilter true &&
+	git -C source config set uploadpack.allowAnySHA1InWant true &&
+	COMMIT=$(git -C source rev-parse main~1) &&
+
+	git init target &&
+	git -C target remote add origin "file://$(pwd)/source" &&
+	git -C target fetch --no-tags --depth=1 origin "+$COMMIT:refs/remotes/origin/main"
+}
+
+for opt in --unshallow --deepen=1
+do
+	test_expect_success "filtered fetch $opt of a moved ref repacks local links" '
+		setup_shallow_clone &&
+
+		# The fetched pack contains the new tip, whose parent is the
+		# local non-promisor shallow tip, so index-pack repacks the
+		# latter into a promisor pack. The pack-objects process doing
+		# so inherits the shallow file passed to index-pack and thus
+		# walks into the promisor commits below the former boundary,
+		# whose trees do not exist.
+		git -C target fetch --no-tags --filter=tree:0 "$opt" origin +refs/heads/main:refs/remotes/origin/main &&
+		git -C target rev-parse --verify refs/remotes/origin/main >actual &&
+		git -C source rev-parse --verify refs/heads/main >expect &&
+		test_cmp expect actual &&
+		git -C target fsck
+	'
+done
+
+test_expect_success 'repacking local links tolerates missing trees of promisor commits' '
+	# Fetch a single commit as a non-promisor object, then unshallow it
+	# with a filter that omits trees. The commits below the former
+	# shallow boundary are now promisor objects whose trees are missing.
+	setup_shallow_clone &&
+	git -C target fetch --no-tags --filter=tree:0 --unshallow origin "+$COMMIT:refs/remotes/origin/main" &&
+	test_path_is_missing target/.git/shallow &&
+
+	# Fetching a descendant of the local non-promisor commit causes
+	# index-pack to repack that commit into a promisor pack. The revision
+	# walk must not die when it reaches the missing trees of the promisor
+	# commits below it.
+	git -C target fetch --no-tags --filter=tree:0 origin +refs/heads/main:refs/remotes/origin/main &&
+	git -C target rev-parse --verify refs/remotes/origin/main >actual &&
+	git -C source rev-parse --verify refs/heads/main >expect &&
+	test_cmp expect actual &&
+	git -C target fsck
+'
 
 . "$TEST_DIRECTORY"/lib-httpd.sh
 start_httpd

---
base-commit: 7e34d8174dcda3435d1404c9a30bef46afe6c13e
change-id: 20261026-b4-pks-pack-objects-repack-links-with-missing-objects-ba49defedef1

