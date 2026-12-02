Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.147
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796201303;
	b=F6drYErnEiaH8q0aDhginJ1KWRblHAFhsUx2266HoVuZQGdTBXvhGNY4h/Zi8mA5nk85
	 OT7d5aVSoss8zAAH3XCP/uYUfIqr+4p62TouI6tC34DuC6PdYEeDz9j3KtQpipHZle35w
	 djRjRQzPR0hnG9hcMBSCOQL+IpnjhYqjz+PvwTu+nVS6ZuEHAgo82neBUoQq49/3Ek5xE
	 7vuRr5Q+rou1SVZGbYiN0i9dZGrWdCfk8wOBL396Xk855cXmB7FFZ1pj9ZAy75v+kaScX
	 5g3lJNB4avFaz+1Q8y3U8sdUFrSJBR0gpAfIefN4RABBfY+lG8PQwKT9QgWDRq7qdHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796201303;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:X-Change-ID:
	 In-Reply-To:References:To:Cc:X-Mailer;
	bh=wfr1wB9JJUH5kNUlPWgE+5tnQKXSXMsPIWkWCJpCtAg=;
	b=YThkO3psEZeg1vXLYqEv+C53mtkLrxhfzBlXqtcslQ4E+Pv08Ds+kEUnLx0iO47176+t
	 Q5BT2MgHX5gx+00iyoMGFC4ghUEOs15eo+/6RM8eMOXa+nu98ZP0LUn6wilz6eFfMRHJw
	 P38dUJgTxYkn6DqSMR7rOk2o1RrwQuVqvlccrBI2A/IWzbBplt6jTVFoOMASbKDY37Kw7
	 VKMJTgH3eIWacXoSXiT1ZiDngxHi1gtoR9APGgN6/4ZQ9ro9lbcFQIwgObZYC32h+mTny
	 ouv3qyFUicSsYSrrdlWA0ODTyZebDp/1AayzQTtWQhbVWwPcTFE4FiV4pmtD21mDjFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm3 header.b=tmr12yjX;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b="jI/PnnV1";
	arc=none smtp.remote-ip=103.168.172.147
Received: from fout-a4-smtp.messagingengine.com (fout-a4-smtp.messagingengine.com [103.168.172.147])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D49E1606A686
	for <git@vger.kernel.org>; Wed,  2 Dec 2026 08:48:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D49E1606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm3 header.b=tmr12yjX;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=jI/PnnV1
Received: from phl-compute-01.internal (phl-compute-01.internal [10.202.2.41])
	by mailfout.phl.internal (Postfix) with ESMTP id F09A7EC04D4
	for <git@vger.kernel.org>; Wed,  2 Dec 2026 03:48:16 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-01.internal (MEProxy); Wed, 02 Dec 2026 03:48:16 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-transfer-encoding:content-type:content-type:date:date
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1796201296;
	 x=1796287696; bh=wfr1wB9JJUH5kNUlPWgE+5tnQKXSXMsPIWkWCJpCtAg=; b=
	tmr12yjXiy+/XZyDKmghWBMjeAQSVmqpZaBQ1pJkSTRjOJpcOS+va+sM+CF7M4GC
	Tblmtj4pMJoPfYYGAdSBE8c7gjVNxqnrbZq1nEsvCRoPC+jgaqotBPSBwvM1yeDE
	KoXd5LcGmXtS7TxezQ9TqSfJhZovS5PgcDF7y67Gobf1PM68cO7CRogN/lcHt2aH
	oV3uBdIz8UW/c80tYHFkqY6UygJYCJL9tKJoisJ9zlBHaK69fy+/atoUFNLghtr1
	8YcvzlyolcgiU6ZA2CGOMFdsnmb1GeyaNgn3DC5QTByazySCoPN+XEMFFEcV4X36
	943SbPLm59FbSuEqiB1+ig==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm3; t=1796201296; x=
	1796287696; bh=wfr1wB9JJUH5kNUlPWgE+5tnQKXSXMsPIWkWCJpCtAg=; b=j
	I/PnnV1ot3PkFRlbFbWclx5bp0RFNv5hURTek2lWZ3tA6/ntKROsgvm7kI6eU1zH
	x5wjOZzNbLT34dtmtso7QfVh/m1BOcDLcYTACOwoxFiARaCxFzlRAPT219dilgwj
	bNl6fEc/V3d+IMn4lSYIS/kMEgMNTr+KeW+I+D0XkurTvgvLxmmA2pI7m0+9Dsta
	C5NZ/6E42z2jpjhn7yfpX1poRVqmGFrya1xzDsbOVxh7rb0cb8BDpf0YLv63vim1
	wRzKg4Rdd8MCjnzuVRbgoK2vukMxg8Idt2SGoHVcS/qTxVBugYjH8ihRIPIg7eF8
	vx7diNp/R52tQkRHUFUHg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796201296; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:g+3SVpO3yZiXX2t9e0dFViYBE8r9U2tCXwMNrDUd3p6zXjB
	tYGudPrpplHNoIoUNE/ds1taoFTnN072h1p9EYYTPztBlz8BXSGfF41H1qVH8H5U
	QCjHags8NJ8JMrW1PG4AgSfKlQYae2D7EwYkXhatW5EXNDIQLvHQ8qysGl5ThTc3
	RoJTt1dJKAfxFiIF7W6S6OtyugQMc/PCS4n9HSkaKGebxJHW570nFrRIIKiSnJOp
	Zv09tzUfTilF7iijNzGG16Q16QNs+5i0ZxA6IculecKG8hLa0aDqTPOEqY67lB4i
	yguJ6ZpFX1LDFc6soqJ241DJUQi1E/n8Pa8/O6Q==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:P8ta+v7WLNpGTbX8WPG4c2BDnFVdT4iXyq5IRqMK2e4=:+zDc73zTVeOCjFt7uc8/2VjM2EK+4f6zGSMXf5guT/Y=;
X-ME-Sender: <xms:UNsPa4nphm_TasWEwUykBsCgDMSEXFVNsVAdQ6oH4fkjOzZXvkyGbg>
    <xme:UNsPa-1FvS2CLBka8do1TGwwRQCmwCx1ZuN2-GXKCyn3Y3UvBnN3zG9csT2c1vxzL
    lD8kTQAqyzzGbJvqAx7dsdJwYivqPRIL7l7YKQMflhvCxHVCHSQ7g>
X-ME-Received: <xmr:UNsPa7rBz_CVzrll3RxPpp-rzAXyjMW0HFOmbSayOK6sIOe3lld6yg>
X-ME-Proxy-Cause: dmFkZTFEcq3CNduG2JUaG74F15r06kkJLMXCT4XvhgS9djmp7XVXoEKx2u35NNFQsPQUCI
    SdiwcsKwxsD9riGsJ4Vy6Q/aHWzIQO1qcUHHrmLoZcqAzZoQIbjTkrcJZaaK4tYEpuR00b
    me5HwuVavxVBUkal6F7WT2lUwcy/TDdhbJq9dzIxerxjC0xvqjqINnS4IuZRdIcWIjzZ7+
    i3EaFXPb1Ewbso8vLNe09E3JDSURjsXGH7zjhFSS15OtlSCVVzMhsi67BJhUycrjDx5PyQ
    IS/dF7FbPiE3FRFr04hnEA7pVo+iP0j0aINTpbnWo3aaZXvm2KJbvtp5z5EE8F23O7etNO
    gy32TOlhYr8gGp9vEEBvfpcAzlIRH0R5GiIazs4RYoXgKQJn2hkgrGeUJaASlLAXW84LzS
    /SVV0AFey/MStYPaaQp1sKmPhv2fVwa4vMLyT+Nkz/HS37t2MxVktz/kEm6faqTsAEfLvI
    c0x3Id3P4uBW4YJdTWe+tlzg5bxLE7n2crDVpt76sX5eaPwm7RcPh0mZePFsXVT+PpKTiG
    HqMeJFVAVS4a3+cHR+vav9M4MfjlDtLFIuqWtufWMivk+qxdeThrH7E28nU/9kNCPm/ytu
    3S0wfoBGvHEIXBBHuk5F43r3393/gxfvaxoRv8y9/oLGT2TnoV3DFQjnWhzQ
X-ME-Proxy: <xmx:UNsPazemGu1x9ANMw6Y17qLk6N5pIiQy5y0bNN4iAWneoUfEwNqDGg>
    <xmx:UNsPayplo38pgGI4N3D0ob__h4He0DAx74PrQwcWu0UYEoVMn49pcw>
    <xmx:UNsPa8EcxCL44AR0X_kSRfbfxA_XMHsP3QQqEz1RbG4ktCFXVxdtLw>
    <xmx:UNsPa6u3LGdEYQwSrP1sunoh-xyoYB_Pvy9sMIrGM43cXWUcpPwG1A>
    <xmx:UNsPa3KUFnoy5QDEQYSMX1Jxg_S9Ta5EUtoKtW2MbALGq-e49qEswTBW>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 2 Dec 2026 03:48:16 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id eb33c7d2 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Wed, 2 Dec 2026 08:48:14 +0000 (UTC)
From: Patrick Steinhardt <ps@pks.im>
Date: Wed, 02 Dec 2026 09:48:05 +0100
Subject: [PATCH v2] pack-objects: handle missing objects when excluding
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
Message-Id: <20261202-b4-pks-pack-objects-repack-links-with-missing-objects-v2-1-23ad4a9a783e@pks.im>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/52Oyw6CMBBFf4V07Rja8Aiu/A/DgscURqQlHUQN4
 d8tNfoBLmZxMif33lUwOkIWp2gVDhdissaDOkSi6SvTIVDrWahYZdIf1AlMA8NUNQPY+orNzOA
 w4I2M/zxo7mEkZjLdz6irpGhRoz8pfPbkUNMz9F7KD/M9uHvZbvTEs3WvMGyRu/fdkP+5YZEgQ
 aexLuIslSpPzj7kSKMot217AyO31NkJAQAA
X-Change-ID: 20261026-b4-pks-pack-objects-repack-links-with-missing-objects-ba49defedef1
In-Reply-To: <20261027-b4-pks-pack-objects-repack-links-with-missing-objects-v1-1-f50f90651274@pks.im>
References: <20261027-b4-pks-pack-objects-repack-links-with-missing-objects-v1-1-f50f90651274@pks.im>
To: git@vger.kernel.org
Cc: Daniel Zoghalchali <daniel@latchkey.dev>, 
 "Mark C. Chu-Carroll" <markchucarroll@fastmail.com>, 
 Junio C Hamano <gitster@pobox.com>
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

Changes in v2:
  - Clarify commit message.
  - Add `OBJECT_INFO_SKIP_FETCH_OBJECT` while at it to be explicit.
  - Link to v1: https://patch.msgid.link/20261027-b4-pks-pack-objects-repack-links-with-missing-objects-v1-1-f50f90651274@pks.im

Patrick

[1]: <CAJwQ=KQynymg4CJOLkyebACYVQa+LhXB2UifniTASkLyArWejA@mail.gmail.com>
---
 builtin/pack-objects.c   |  6 ++++--
 t/t5616-partial-clone.sh | 55 ++++++++++++++++++++++++++++++++++++++++++++++++
 2 files changed, 59 insertions(+), 2 deletions(-)

diff --git a/builtin/pack-objects.c b/builtin/pack-objects.c
index ca3a891dfbc..61f2d8a067c 100644
--- a/builtin/pack-objects.c
+++ b/builtin/pack-objects.c
@@ -5084,8 +5084,10 @@ static int is_not_in_promisor_pack_obj(struct object *obj, void *data UNUSED)
 		.source_infop = &source_info,
 	};
 
-	if (odb_read_object_info_extended(the_repository->objects, &obj->oid, &info, 0))
-		BUG("should_include_obj should only be called on existing objects");
+	if (odb_read_object_info_extended(the_repository->objects, &obj->oid, &info,
+					  OBJECT_INFO_SKIP_FETCH_OBJECT))
+		/* Missing; assume it is a promisor object */
+		return 0;
 	return source_info.source->type != ODB_SOURCE_PACKED || !source_info.u.packed.pack->pack_promisor;
 }
 
diff --git a/t/t5616-partial-clone.sh b/t/t5616-partial-clone.sh
index 7cc6f58a31f..97a72e161ce 100755
--- a/t/t5616-partial-clone.sh
+++ b/t/t5616-partial-clone.sh
@@ -747,6 +747,61 @@ test_expect_success 'after fetching descendants of non-promisor commits, gc work
 	git -C partial gc --prune=now
 '
 
+for opt in --unshallow --deepen=1
+do
+	test_expect_success "filtered fetch $opt of a moved ref repacks local links" '
+		test_when_finished "rm -rf source target" &&
+
+		git init source &&
+		test_commit_bulk -C source 4 &&
+		git -C source config set uploadpack.allowFilter true &&
+		git -C source config set uploadpack.allowAnySHA1InWant true &&
+		COMMIT=$(git -C source rev-parse main~1) &&
+
+		git init target &&
+		git -C target remote add origin "file://$(pwd)/source" &&
+		git -C target fetch --no-tags --depth=1 origin "+$COMMIT:refs/remotes/origin/main" &&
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
+	test_when_finished "rm -rf source target" &&
+
+	git init source &&
+	test_commit_bulk -C source 4 &&
+	git -C source config set uploadpack.allowFilter true &&
+	git -C source config set uploadpack.allowAnySHA1InWant true &&
+	COMMIT=$(git -C source rev-parse main~1) &&
+
+	# Fetch a single commit as a non-promisor object, then unshallow it
+	# with a filter that omits trees. The commits below the former
+	# shallow boundary are now promisor objects whose trees are missing.
+	git init target &&
+	git -C target remote add origin "file://$(pwd)/source" &&
+	git -C target fetch --no-tags --depth=1 origin "+$COMMIT:refs/remotes/origin/main" &&
+	git -C target fetch --no-tags --filter=tree:0 --unshallow origin "+$COMMIT:refs/remotes/origin/main" &&
+	test_path_is_missing target/.git/shallow &&
+
+	# Fetching a descendant of the local non-promisor commit causes
+	# index-pack to repack that commit into a promisor pack. The revision
+	# walk must not die when it reaches the missing trees of the promisor
+	# commits below it.
+	git -C target fetch --no-tags --filter=tree:0 origin +refs/heads/main:refs/remotes/origin/main &&
+	git -C target rev-parse --verify refs/remotes/origin/main &&
+	git -C target fsck
+'
 
 . "$TEST_DIRECTORY"/lib-httpd.sh
 start_httpd

---
base-commit: 7e34d8174dcda3435d1404c9a30bef46afe6c13e
change-id: 20261026-b4-pks-pack-objects-repack-links-with-missing-objects-ba49defedef1

