Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.154
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796201166;
	b=0dAVEzOWJokOKawpJuEp/TtF2ndlUSqIziqeVdhipg7O3xrxc3ys//h7LvZam5tnsBpZ
	 6TQmSmTU2owSQIRLifAZ0Rrf32aCevxRzO8Of38OW+TvxKWAHGz1J+y73nHs4QstBjuTc
	 DfIRtEEDOa1Sgo4mGguVj9sKqHBGmomu0bGRBdmzYg1955bWfnciSOAdMIcu0Eu4AErO9
	 8aMeLVwM3mygJT0kHVkVcyRkHGbta4olZESqEzwvsD7coU8YQfDSxRT13t+UnoeR6WM28
	 DN5ezklwIH+RbxlDSAxYTZPfWAF9qP/mNzBzIt+r8185dhsFbS+OrP9Mh7mpi0m7ztQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796201166;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=WDGh3+DQUCmROg9uV4vAQn5Wm6hsh/uz1cNpCqopZkY=;
	b=ZRNlSymrT9gFC0lqDJT0nYZeg7NT37KUaPN4v6aWoIKPs2W+Pa+mFCe4wPdhlsgQqLDp
	 sdpj5nxmGJePerReqe8eVRA/7ObP1hq5A2h2+w6yXdGhRL3TyIh7rUM781VQOWaH5hOxe
	 SDDg0C2mZfQVdw5jsrFGtBZPXYmA1WisSc40vWxiWX6U+EHOg1Jpb4EiywEV6kqNvqIDl
	 jIxxeZvu/PcgDa/p5GNI42FmisVUyerlWWJaJENlj5EfUipxKIBdSXr4u+NtyIy+CP4PV
	 3rvLTiELwwc4187T48mTxXuiK3Z7qXtH6fr9zERfZ1wg8brp3J0NuD61VddCgcow9uQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm3 header.b=fCqrRoEu;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=Pqsx9CbV;
	arc=none smtp.remote-ip=103.168.172.154
Received: from fhigh-a3-smtp.messagingengine.com (fhigh-a3-smtp.messagingengine.com [103.168.172.154])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82B20606A32A
	for <git@vger.kernel.org>; Wed,  2 Dec 2026 08:46:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82B20606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm3 header.b=fCqrRoEu;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=Pqsx9CbV
Received: from phl-compute-06.internal (phl-compute-06.internal [10.202.2.46])
	by mailfhigh.phl.internal (Postfix) with ESMTP id B4D5B140016B
	for <git@vger.kernel.org>; Wed,  2 Dec 2026 03:46:04 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-06.internal (MEProxy); Wed, 02 Dec 2026 03:46:04 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-transfer-encoding:content-type:content-type:date:date
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1796201164;
	 x=1796287564; bh=WDGh3+DQUCmROg9uV4vAQn5Wm6hsh/uz1cNpCqopZkY=; b=
	fCqrRoEuEULcjE4www7a72jaU6+kRT8J6dEBW0S15C6OOhnM2czQeTgXcfh+L0Gn
	wNbIymI4n79fi0uaqtazwQaETLxWiTMrXDZ3FmgYwpm4KXqCsmGo40j9Qgpe6zaS
	Dbrt092EIu4FsjNsIA2BCkqTuazd36Uf4z0/N+xhMR4CU9hl5yX+LYOip562KZHd
	B13dd+jAjbhUGHepDyNrVw3b2ZHKN79V7Kipf11FjWCReQX2GUHXuQ2OodeH6sPZ
	1cCYg16XLuuYdiwdolGwF0uQV/JOFB4U71sxP5LCjiW5J5LjF6CKRJ59QZYL+akQ
	3pQPW0q3PD4FMIUP71b/8A==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm3; t=1796201164; x=
	1796287564; bh=WDGh3+DQUCmROg9uV4vAQn5Wm6hsh/uz1cNpCqopZkY=; b=P
	qsx9CbVQ51fHeVkA/LH5hVXll4NmnP3p1Zbgl6mP3N58hn6gkqdJY7GuXCj0/wWE
	qb5twWAvi+0Rr/iIZMj+nL8Y/u9n+5s3bD28ltGAmAb4uW7dL91nd2Lc/9JDk+93
	wI8XZbjk9YgjjS6jZL/ZXPHWxOVDpouUOd8xRTjpMRKIcsZqaAFyOSHy/tmmpZ5X
	gAIcxbA3xt4hAbn1mzXaIFd6dICy04a49RO3/hNtfZObVlXXwSwOkUic+SoKNczE
	gSDzdF+LVvbIC7rCmKO+HyBDnJSF8URQc0iNGOj3FKyWaBgsKhJNaeVqzynm7x+i
	uJA8HghCj6euEtosgEYfA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796201164; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:oL0Q305D0fX8K5tZUVsOrGyAAeY3udhCZCLujeKCcPEHY1e
	Dc2v16651qweM1DEGT6wKlfi23d51JwQZjr6wafGyo0jeVS6mGyOD/zE0S4gR3w1
	6rLVNnHFPrY3ZH9xfMfkF6NlDMmCRS0UHXiZCPQuY0Zszsk3EOzIkXozqSNMBVIA
	KATocF2JGrr5Szhw4/4RPmmszMuba4c/wlOkjU9TUI3LixnGtE7ew3/wk0XS5aH6
	oaj0omTq/Nvfs+JCIPD8xtsXUl0S6gdTCbu3gol3toyc+rifqdIw49Fxn16hoMdh
	AvSbqN7z6WvPHw+pVsllsdYNQ7ahYmF+N3EHI+A==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:pveLJgKwjsJgi5jKB/YkbRUsl0rgRveKeVzXnfKxrBA=:tkZe5fFbW/nnITGJlSTOLxLWvwJ/a2KJaNZ2H8ogKyg=;
X-ME-Sender: <xms:zNoPa62vMP7ZVdQF-dUV220BIGi0Dl7lQy2VL_P6b6JGCa42Pzz49g>
    <xme:zNoPa0gy3qPsXomDQXJXPlsLMCFSj1AWR-fy9y8d6qvrSXzJpazs-2UZBhrKu2jHb
    Hjy6QKJHXhGvpLHpRd_u47XBVHmrLNcmxCCYqDO4PF1dVllllEiIXI>
X-ME-Received: <xmr:zNoPawQhpmVNsXSc80waDsysex59Wg17kj52WpZfJDdGNTced8y8Hw>
X-ME-Proxy-Cause: dmFkZTF4c8Tw1zSPMt03Z3UGtD4OGuAHr5Ng+HZj1bA+SaRPdzdP2I6iOgOKgPeX2lsGrn
    wkRbMna3aG2y9Jt/+4m+B1F4HegeGlgtv7hFFPEtBqDHZCqjBGpqjZjGxsFie1HTMGaUxn
    Z0evGLwxG7lfsC4SAVYXy6HWG25wzhB6QxFM8UoQASN+0XwfrBCu8Mu3zjLdgJ4xxagt7l
    EJfqhmrZTxkquWV76RUU6Hk1cu6MsS3PP1hHTJHiE5ewnHMiYc05fiBrYJBgfTYnVvpQEr
    rZ+SNjPaKxY48zhAPphA5mTJz/9UJhP9rOUX28bOs4pKYEV5wyOGdLhr0BSu35rZFyDufC
    PGWc1xhmqQu8VZcTDfbYXGCiP2LT3szvhMDx/PgKZkdOWcSc/4KrcPtO5x/9GvIFVkLB66
    HZ6+Qtw7+USsJ+d+LkvZqJriym9YgHORx0NVkRHGlmlS7h8UgTtfzfGEnZw57mBnP5H4vE
    EvpC8h5ivu60qquIIECKplpJgP34Xnx85ZRKd94J3K7KKaPgnD1kc2y4n8Oel9U/gqPqge
    n3lC7JaB8t4tX+aNey8RtA37uWEkk7t/oKIy4bDxhiOLdLh0k16zlcGhp6+2g8MJ8lTxPf
    v1KmLT1zkYAYsH4vLk4T/HC7gmOf7Qm6ktrWm/RBg9FYaTKjMfEeSeq2E3IA
X-ME-Proxy: <xmx:zNoPa1gq4Fk5ZjUO2wxXg7yPensZ7eQrtJLuDHT9AlJz8dfpT-qZYw>
    <xmx:zNoPaw6T_m3gMW9A7k5zyFdI4bNw0w0O32tZaQR4yI9YfEs38VVNFg>
    <xmx:zNoPayCy_EwG1OFY3OC7ZY8nvw9chyMn0SPdcBztwr3m7lKcwRkybQ>
    <xmx:zNoPa3ah8zJx5l8YdsPOjOWRkcZbp_b51JPZIIF35Z3jNSwC8AciHQ>
    <xmx:zNoPa6IJ43rlgR_EYI8hFCv9exK2f80KaF-AtVUNv4LjHz74Mi68HpkF>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 2 Dec 2026 03:46:03 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id 8e5f277e (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Wed, 2 Dec 2026 08:46:03 +0000 (UTC)
From: Patrick Steinhardt <ps@pks.im>
Date: Wed, 02 Dec 2026 09:45:49 +0100
Subject: [PATCH v2 2/4] refs/reftable: don't write new table when expire is
 a no-op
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261202-pks-reflog-expire-performance-v2-2-17b2d6dd4867@pks.im>
References: <20261202-pks-reflog-expire-performance-v2-0-17b2d6dd4867@pks.im>
In-Reply-To: <20261202-pks-reflog-expire-performance-v2-0-17b2d6dd4867@pks.im>
To: git@vger.kernel.org
Cc: Toon Claes <toon@iotcl.com>, Junio C Hamano <gitster@pobox.com>
X-Mailer: b4 0.15.2

When executing `git reflog expire` we may of course end up not expiring
any reflog entries because none of them are older than "gc.reflogExpire"
or "gc.reflogExpireUnreachable". But even so, the reftable backend would
end up writing a new table to disk anyway that contains basically an
exact copy of the current reflog. And with the "--all" flag, that would
happen once per existing reflog. This doesn't result in any correctness
issues, but it is of course a lot of pointless busywork.

Skip writing and committing the new reftable in the case where there
aren't any changes, which results in a nice speedup:

  Benchmark 1: git reflog expire --all (commit = HEAD~) (10 runs)
                  mean     ±       σ          min     …     max
    Wall Time    736.0 ms  ±    11.7 ms     720.0 ms  …   752.3 ms
    Memory       117.2 MiB ±     0.1 MiB    117.1 MiB …   117.3 MiB

  Benchmark 2: git reflog expire --all (commit = HEAD) (10 runs)
                  mean     ±       σ          min     …     max
    Wall Time    370.3 ms  ±     3.7 ms     363.4 ms  …   375.6 ms           -49.7%  (2.0x faster)
    Memory       116.8 MiB ±     0.2 MiB    116.5 MiB …   117.1 MiB           -0.3%

Signed-off-by: Patrick Steinhardt <ps@pks.im>
---
 refs/reftable-backend.c    | 14 +++++++++++---
 t/t0610-reftable-basics.sh | 30 ++++++++++++++++++++++++++++++
 2 files changed, 41 insertions(+), 3 deletions(-)

diff --git a/refs/reftable-backend.c b/refs/reftable-backend.c
index 4216a18684d..a8e0c1432c8 100644
--- a/refs/reftable-backend.c
+++ b/refs/reftable-backend.c
@@ -2607,6 +2607,7 @@ static int reftable_be_reflog_expire(struct ref_store *ref_store,
 	struct strbuf referent = STRBUF_INIT;
 	uint8_t *last_hash = NULL;
 	size_t logs_nr = 0, logs_alloc = 0, i;
+	bool has_changes = false;
 	unsigned int type = 0;
 	int ret;
 
@@ -2696,17 +2697,24 @@ static int reftable_be_reflog_expire(struct ref_store *ref_store,
 				    logs[i].value.update.message,
 				    policy_cb_data)) {
 			dest->value_type = REFTABLE_LOG_DELETION;
+			has_changes = true;
 		} else {
-			if ((flags & EXPIRE_REFLOGS_REWRITE) && last_hash)
+			if ((flags & EXPIRE_REFLOGS_REWRITE) && last_hash &&
+			    memcmp(dest->value.update.old_hash, last_hash, GIT_MAX_RAWSZ)) {
 				memcpy(dest->value.update.old_hash, last_hash, GIT_MAX_RAWSZ);
+				has_changes = true;
+			}
 			last_hash = logs[i].value.update.new_hash;
 		}
 	}
 
-	if (flags & EXPIRE_REFLOGS_UPDATE_REF && last_hash && !is_null_oid(&oid))
+	if (flags & EXPIRE_REFLOGS_UPDATE_REF && last_hash && !is_null_oid(&oid)) {
 		oidread(&arg.update_oid, last_hash, ref_store->repo->hash_algo);
+		if (!oideq(&arg.update_oid, &oid))
+			has_changes = true;
+	}
 
-	if ((flags & EXPIRE_REFLOGS_DRY_RUN)) {
+	if (!has_changes || (flags & EXPIRE_REFLOGS_DRY_RUN)) {
 		ret = 0;
 		goto done;
 	}
diff --git a/t/t0610-reftable-basics.sh b/t/t0610-reftable-basics.sh
index a7027458395..d808f1887f6 100755
--- a/t/t0610-reftable-basics.sh
+++ b/t/t0610-reftable-basics.sh
@@ -912,6 +912,36 @@ test_expect_success 'reflog: expiry empties reflog' '
 	)
 '
 
+test_expect_success 'reflog: expiry without changes does not write tables' '
+	test_when_finished "rm -rf repo" &&
+	git init repo &&
+	(
+		cd repo &&
+
+		test_commit A &&
+		test_commit B &&
+		test_commit C &&
+		cp .git/reftable/tables.list expect &&
+
+		git reflog expire --all --expire=never --expire-unreachable=never &&
+		test_cmp expect .git/reftable/tables.list &&
+
+		git reflog expire --all --rewrite \
+			--expire=never --expire-unreachable=never &&
+		test_cmp expect .git/reftable/tables.list &&
+
+		git reflog expire --all --updateref \
+			--expire=never --expire-unreachable=never &&
+		test_cmp expect .git/reftable/tables.list &&
+
+		git reflog expire --all --dry-run --expire=all &&
+		test_cmp expect .git/reftable/tables.list &&
+
+		git reflog expire --all --expire=all &&
+		! test_cmp expect .git/reftable/tables.list
+	)
+'
+
 test_expect_success 'reflog: can be deleted' '
 	test_when_finished "rm -rf repo" &&
 	git init repo &&

-- 
2.98.0.rc0.245.g55e557da3a.dirty

