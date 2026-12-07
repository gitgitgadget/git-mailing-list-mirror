Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.150
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796625454;
	b=iny3v9sIsjwCMAWCB0Q6p7Trbemph1S72RTmsCkuGNKBKyt4B2GlcqBQlJVStOC+ri/p
	 hxIgzQmk5YnfwxB21QQGOOJmj+PbDEly07m1Epfc8CaSINA72h6dgqt0ixwb+QEoNVkHN
	 CGOHeU0tRbnSIjMTm4lVAO3ytPb/uqxek7JsB8+VxRcnuc2zxZLcreFe0aZU9fYOdxCMr
	 nz9ZYuwlHRxtqJu4YVBdduA0gbZzZE0IVez5c7kj4egxftAKgZ9VoOeDxl+bU1SevzP/R
	 QdVqiVeQa2uHiRPlvFVKF2P8+a0pJPMkpIUuIZxmKfqnA28FMdKZMXF1+Qk+xHa5AnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796625454;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:X-Change-ID:
	 In-Reply-To:References:To:Cc:X-Mailer;
	bh=E6JjV5jHqjv+xY5SkczEJEQ12iGJ3RbcfPVnCnCirp4=;
	b=TVGA6nxYB3clKtFezfSy2weoYoftIeaRiNibgZ38weUw5EcPTVeJYRQFF9Xq98KrDzj+
	 bxIUFDnDPg4euS4hkgmyFBd/eMBMIQAz57fBD9VFB+ZMtED2P5LyWQkuBNbO2apFSFgDd
	 V8HKBN059OIekQz46QcUokNIpqR6ONai5mSuNtjOtvvbJx/ALqCdIXLX9aaQZoNqDfesn
	 FgJCYIoKpNlypGlg2LzKIIZI5giKC4iD+hmnmnIPVz3x6w/mdiQsRfHrRKwegNxXrVCjo
	 8q6G+lkLw6yaoJxNV3eB/eseFeJE6dsNaJ/StgzZWlzaYsoO8lDT1RY2VcS1A51WPbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b="eK+//TYJ";
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=bWV21vPo;
	arc=none smtp.remote-ip=202.12.124.150
Received: from fout-b7-smtp.messagingengine.com (fout-b7-smtp.messagingengine.com [202.12.124.150])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A578E606A32F
	for <git@vger.kernel.org>; Mon,  7 Dec 2026 06:37:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A578E606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=eK+//TYJ;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=bWV21vPo
Received: from phl-compute-03.internal (phl-compute-03.internal [10.202.2.43])
	by mailfout.stl.internal (Postfix) with ESMTP id 093461D000FB
	for <git@vger.kernel.org>; Mon,  7 Dec 2026 01:37:33 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-03.internal (MEProxy); Mon, 07 Dec 2026 01:37:33 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-transfer-encoding:content-type:content-type:date:date
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1796625452;
	 x=1796711852; bh=E6JjV5jHqjv+xY5SkczEJEQ12iGJ3RbcfPVnCnCirp4=; b=
	eK+//TYJmbbL0IimlL9ZG3THx234VXMRgHm/Ee6BLsMe3FhLYIQiUu9whAU3VGOR
	MG4lkT8fAUvcXeMWW03EBd5WWjGW0UbK0rwAvJ7UACWDK+IcjeXzGvlB1RWqc9TS
	CTEThvJBaRLwqTNT5xiGy6Z9hHpXndhT9mi8sL+k8Wo8cZCvaHxDxhHHj5XTmAye
	59ssnn/5kpFRb025gAGe9IbZ4PxT1AP5sp6tIbTvPuhHjHVuKChI+hHHS56aGZU+
	nPX0j0xDMTyptFXoSyaJmvapHY/QA44oJ0ciPFp9eA5FDauhMfPBDzCUwwA0DoY0
	79cAf/Zchyc4sMXQZXmWng==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796625452; x=
	1796711852; bh=E6JjV5jHqjv+xY5SkczEJEQ12iGJ3RbcfPVnCnCirp4=; b=b
	WV21vPoOBw6z3R+oRB4QaSq/TVgEsuHJm9HiBfVB18b1u1ZL20InWOuHr4QhAKFb
	PdIu2U9J9BQ0udqo+SV1rF98jNjZEJ4coOkXZPa+JdBRb7GlFWALL90vXRNp7cYF
	JvwWribsAGbhwLXiClBxPSsmlYFr7w+Xr56xUSYJk0ysubBt6TU37OzNxb9A49Nj
	D9wCpWKQir7ZI9D3W3a7TZiojQrIvVqseu2MaJF+62dSTJ5f2k0477+3fQYaUDqI
	NDUrMFiYq/jWbfMqlOFNEn/7tYzHKtCY7l60FKw11MnvVLagdgY5nIbx1PUJ7z1D
	Wkmcl4zQld3SzX0KuMUEA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796625452; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:P02k6aUGbfA0oASypJBx+VLDO6XbpGjoS93JGuWBmjj1HtD
	QeSjg2psOG9rPrcdkxTcm8WVZ54UgFy6HMGHa7ISFUJ8wNjmrPVWEEim9E/gyt0y
	b3GGCZtfhmV8dsUa0BDD6ZiCa7R3DqULqpH+U9Jt3f0nywhv9jzJyuRRJg4OeWi4
	CtyFD5eHxmc57gbhWG7y4U+OUT1nJAIq+DTnbs8GMiUjjFH/lcBpmFLFVPA/yI0m
	3qSEf/tqFpkWst5W1RlonOZ25YwOB3HjvvHguahsotJviHonYoNA099PG1r2tu1+
	J+j02fAE6nn0gWm1XUSZrtZZNERt7MaTrQ8WHLg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:+YbobSYH0YoIkd5qQNFtbX9noiXM86I0pbKEtAKmwlY=:MShtIHPRIq+cJkZyNRj1i0oKLFKtbzwdlF5ibyKP85Q=;
X-ME-Sender: <xms:LFQWa-BnlX3vta63uSors9PwoPZQWQNJDUaXAHEdBP72Aoi6Cesa1g>
    <xme:LFQWa_ZgndGZJpd4bughKH7lQIzj6dE2mQn1J0pQbg_9KfccaASlIIVV5vx3NM535
    OlZqjNFGgV3OIXFZuSbIDaM3GsN4EV2D4XF6uUtqU2uFrPyzdJG5g>
X-ME-Received: <xmr:LFQWa57f-f6ldVDL6HHuQkakDYxuNXUCo1XxyXWr9-ZuFmsRvLIc4HWDFqA-_t5W9IieV1Q>
X-ME-Proxy-Cause: dmFkZTE9EFPD8YpauKibX1RlKuh1/Rpe3oXrMVlH6xvW7w3EFVQ8fvz13TyR2/of9RMhcO
    1jeYKq7lkst+c5f/FB7DJs7CJlpgoIO2JO1JJcsLveSs5YjCfv0NpFjRO+n6K0pACIC4Yq
    Ya7BaXLOuCT+MENZt75YfWVEZBNTRJLGsUU/gAIP0i+HqCIrjoyr20IejqkMtEats6hlNh
    8J/tacwwfRUmrvlnch+IbADlPvkOSdWE/Zjl4BCcdO4sLdZvWz0QFrZfJ90J9D4XIvxFMB
    +czbuL158QjP3HbfPTeZfm/eNwe+kpzFtcXh43Ru8klYZqz9piWegE/r83Uq8Gdn0lUjiC
    h0q5IOMjWtbNiT4oL4TOdpF1ttjpX4Qx3knkaBIJvI+7ZDMgbFIMJZZ9HuGSJOkYbAq2FI
    IdKlYq7ujg7BNDqcA7Nwy5kngUdmQozS3afgflix/+WQIwa/WmxUkEginxsTan0cdaB8DX
    U03GlrZLzKlOaxYh3wIcLjg6QZER4GcXAGAtYFmJI8bLQfmxcJeTowUws7I3UI8Kncn4US
    VrjWM7OSn7hiaLsF0HIpecfZDzeIMWW0rbqPmyORJFNn+Tm69qJLhvhY/lpgOm12pmPqc1
    PbCzp0YRusC8HSKYoxWNYHmqTuHq7mOOXf+9JkvUotkthYzeEZ06fs5Xh/vQ
X-ME-Proxy: <xmx:LFQWa4ZUlb6N0SYZuCob_UOHcnUIXwNoKlv6Sku61Zqn8vR43ShyMA>
    <xmx:LFQWawgeI6Sy_FVbOawIz_uboEBE6cz2iL27lyNlVTxFhS28HxqjeQ>
    <xmx:LFQWax9TSxMd0jKovKU24wNazuZQYUcXnvlmDtd47fE_RKmWvX9pug>
    <xmx:LFQWazqGjbxSxvUgP76fIvfGuEnh3FmBmzfNxjlY1GZHk26rNJkX0w>
    <xmx:LFQWax01S299Knj57u_mTjocm46rx2MUR7xlpUbo_JT6JxLkJ0-nRyLP>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 7 Dec 2026 01:37:31 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id 6c057454 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Mon, 7 Dec 2026 06:37:29 +0000 (UTC)
From: Patrick Steinhardt <ps@pks.im>
Date: Mon, 07 Dec 2026 07:37:25 +0100
Subject: [PATCH v3] pack-objects: handle missing objects when excluding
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
Message-Id: <20261207-b4-pks-pack-objects-repack-links-with-missing-objects-v3-1-24e4fda3fa90@pks.im>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/52OzQ6CQAyEX4Xs2Rp2+RNPvofxsECB+gNki6gxv
 LsFI945TJNJJ/PNWzE6QlZ7760cDsTUNmKCjafy2jYVAhXilfFNrEWQhdBdGDqbX6DNzpj3DA5
 ne6VGPg/qa7gRMzXVkshsmBZYokgr6e4clvScucfT1/N9zk6wKVET9617zcMGPeV+G5KVGwYNG
 srIL1M/jrRJwoOUbOmmpgGD+SPkrEUYQZjAFqFNbbILcEGM4/gBX5tQumwBAAA=
X-Change-ID: 20261026-b4-pks-pack-objects-repack-links-with-missing-objects-ba49defedef1
In-Reply-To: <20261027-b4-pks-pack-objects-repack-links-with-missing-objects-v1-1-f50f90651274@pks.im>
References: <20261027-b4-pks-pack-objects-repack-links-with-missing-objects-v1-1-f50f90651274@pks.im>
To: git@vger.kernel.org
Cc: Daniel Zoghalchali <daniel@latchkey.dev>, 
 "Mark C. Chu-Carroll" <markchucarroll@fastmail.com>, 
 Junio C Hamano <gitster@pobox.com>, 
 Alessio Attilio <attilio.alessio@protonmail.com>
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
 builtin/pack-objects.c   | 13 ++++++++++--
 t/t5616-partial-clone.sh | 55 ++++++++++++++++++++++++++++++++++++++++++++++++
 2 files changed, 66 insertions(+), 2 deletions(-)

diff --git a/builtin/pack-objects.c b/builtin/pack-objects.c
index ca3a891dfbc..33dfd7962e5 100644
--- a/builtin/pack-objects.c
+++ b/builtin/pack-objects.c
@@ -5084,8 +5084,17 @@ static int is_not_in_promisor_pack_obj(struct object *obj, void *data UNUSED)
 		.source_infop = &source_info,
 	};
 
-	if (odb_read_object_info_extended(the_repository->objects, &obj->oid, &info, 0))
-		BUG("should_include_obj should only be called on existing objects");
+	if (odb_read_object_info_extended(the_repository->objects, &obj->oid, &info,
+					  OBJECT_INFO_SKIP_FETCH_OBJECT)) {
+		/*
+		 * When an object cannot be found we treat it the same as a
+		 * promisor object and exclude it from the pack. It's likely to
+		 * be present in the promisor remote, and we cannot pack a
+		 * missing object anyway.
+		 */
+		return 0;
+	}
+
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

