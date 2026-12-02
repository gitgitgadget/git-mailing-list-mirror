Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.154
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796249771;
	b=vnKxTEFWDbRLcCCLeR5QM94K3Q77uP+JlsHiF5Z1aHmkDEAO4EmpmFrBTq2z1UMSQNFT
	 5hftQ1NZYncztOVpA7zzfpubdrb06CLkgGPrwz8VrLXxOPK5mTmPEiBTdc4kAad4tgNlx
	 Yld9f55ODbJlRt6zKCsGkKvPKwhQPpwG6HscAvi7YcMHXvatCkSZsjN3g7UqoRRcEpwin
	 GjZmbbcdclj2Ub1sesrCc2fcS4HOeyN5FIwRpaR40Qb3tMJRnLTQjDqZDRH4BoBrJDiJY
	 AeJmazIsu6i7YZcKikoIcy/r9eAoHLFqG2YfLlkyx6+3IirQ2PyaCOvihq4BS40DBgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796249771;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=zAz7ILBT5boMljkbRdAecsBH0Gy/VhRYGfJAAf0Z1N4=;
	b=0mt1VH8BsPGlhYvJE4EKFC6aEABhc/t1d67Ejpl2GE9qIja2Kai2fsh0yDMfScOTbXxd
	 YsmUnXchiY+vJKrSNKzUeNOy4XhdZ41SOT97kShSjEikLK0W8rzip5QjgwrytlXSkzKeV
	 3b2vaFskbUA/hLlslMfjvO19L4pTU+aZrcwfVlWRuFppcXnCOfN2V7Rstpk8BLYqlgBSH
	 zvE4/eKexxkY2HLBR2C0XBN0NWN7FEDetyOL/sRlRmttNJz+Fho4WYg3PJoRyx84T9OAG
	 4+LHPDiKMHRwwBx+DJMYVMfx6IcWybXLcLMQjP5x7i/7BU/mxhctF57cgsnYBHIThFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fastmail.com;
	spf=pass smtp.mailfrom=fastmail.com;
	dkim=pass header.d=fastmail.com header.i=@fastmail.com header.a=rsa-sha256 header.s=fm3 header.b=H56bd705;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=mQoJv1v7;
	arc=none smtp.remote-ip=103.168.172.154
Received: from fhigh-a3-smtp.messagingengine.com (fhigh-a3-smtp.messagingengine.com [103.168.172.154])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A656D606A322
	for <git@vger.kernel.org>; Wed,  2 Dec 2026 22:16:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A656D606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=fastmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fastmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=fastmail.com header.i=@fastmail.com header.a=rsa-sha256 header.s=fm3 header.b=H56bd705;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=mQoJv1v7
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailfhigh.phl.internal (Postfix) with ESMTP id C9A41140012F
	for <git@vger.kernel.org>; Wed,  2 Dec 2026 17:16:09 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-02.internal (MEProxy); Wed, 02 Dec 2026 17:16:09 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fastmail.com; h=
	cc:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1796249769;
	 x=1796336169; bh=zAz7ILBT5boMljkbRdAecsBH0Gy/VhRYGfJAAf0Z1N4=; b=
	H56bd705kBcUhJJcQpteUx7eNY7z/tLZajP7dGDfGdm/CNKR5l6TZU5h0PpzIY4k
	75WdMWVSoyENjHZ7vPbJ3gzS0MC9051RkGNAum7LLmbvIAftgl2LL8MUA6Gtlz2/
	UoQhpJ4mWVzUq8RAnDKLjqeW2T2bZ+oox9PWruoA03bDZxpixO0NBDra2XuK7uWh
	iwpGNWpDYr3RRhNYzkhsZfwzGDfqhJ9DGzTWMHfyxEGLUjwSuWFihPIkeI/EYXsU
	XEKTF2BY5R0tAwmaS/9QawE5S5Gbqkcn++Ko/GLaE+2InvmMwnWUVx3zFOwVYbEJ
	GEQf9NbZxI5P0xvok1LIIg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm3; t=1796249769; x=
	1796336169; bh=zAz7ILBT5boMljkbRdAecsBH0Gy/VhRYGfJAAf0Z1N4=; b=m
	QoJv1v7/Xtlp5FX2dZSbgMyYjF/pV1XKSyKn2hz5d3m98Gj7qANEHCRSoQ7uWtkj
	OKJJbejE0hNEvbR5rvSw2hKEDS5fX62SBQs5gRdqveaDMYcrgluH6PkilqOcEfn1
	jt6dejnX6RPqD14XgQrRCyB6Wa2qRfF4TQ9pqf5daMF5Vkd1xmOrO7FLcQoQxUPH
	web+Xkh/Ea8hrcwoxaaBlQQ38rCgg9xVZ3RoYqCSTwfH1jMcPnpesr/wsBQPM4Bo
	cUrTnNcJ9cX7UrVPJQeL6b584fOMelY4j9BHbLq2Z9oAUSFD6U9AR1WYH+9yUN+j
	5S2h1rk09iXX/mm9qVO+A==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=fastmail.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796249769; d=fastmail.com;
	mf=PGtyaXN0b2ZmZXJoYXVnc2Jha2tAZmFzdG1haWwuY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:UoDWN/Zeqon9MUEa3AiJd+bJrdU32tS5aXe85auEA+XqeSc
	SfPl14FT+CSJVhn5aQP74wXvURLvEOC6I8z+lRdjGW/z7P8+n2M7i+7MtmFdi9oK
	QoxwHKqiauSl28WUHlMP8osGhDV/sJLckoB1q/8eWsUmz3AhhqPQ64Vz1hp1HCGb
	QdWAECe5p5MMaBZOFBF+0rLbovsSmeOk6zzeZPbS1vLrEfwLBCjLSOZ3M2R+sVAp
	y/LoTUF443nU4jQrPhBDJ3wxtv09mIAyTsz1YEbbs82CH90tZvdQvQqRDNfAL8B9
	Ed2ht+WlheGLrw6/gqVd0bM0DsT0U3/lXB4m0/g==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:b7PDmt73rqxAZ6KcW23gzdnnRozCynzeHHDAe59emQw=:zmVSGgr12DyAgxBKx4xrNwga4gAOc/BWG6NKwUZ0D8k=;
X-ME-Sender: <xms:qZgQa_TFwxjEn_GVBmCbiBle4aLj0Hd2uTj4wQrv-XUPYEaQW7hlYRs>
    <xme:qZgQa2wguFzE_ZcZVAC_ZTkkN2iB3U8qGAgD-FObUVQ4doir35K9yJxV2-pDgemam
    BUVKSPxC48gU_axOHLJWyZPCiM6wUpt1de6P5pRyJ8h80MUdegBxaY>
X-ME-Received: <xmr:qZgQayfMX6c4wcinWyNzdPZLWva-oxcamsLwaUUeLoa__TE72ZCrWY6QNghuINvPC1k-OSbGjUrmDBhFpyiYT3KBjyMHLIHepCokj0y_9ESjz24leeaJcJs>
X-ME-Proxy-Cause: dmFkZTEDeUOuk22r/cfRL9reyGtK9cuHVwTXlrZxi6YNHi0FhGzxzYm8IUUCsRp4PnwRQR
    Z3doMK+n1OpL8lUTlMuuUXql3EWRpe3SMfh/akzXGXXSVq30U27pXWgrKA8ak6WjnnT0p/
    UHrqbR8oLmiLX/7Vn9QJc4FL2b1bBThFHZxka/pKfc/T9JVvRe0ynpxwmcs8e9EEzQFzqg
    rTxq0nY2dWed7vR/lGXkdglboXYa4dnNA/gx++yEVJB7QwHSFlgxRPlRUmqKnGP8steU2K
    zTMnLbimsgpSvZSnQNh3arAx+t5fPX7uIZes9uuzytTZNY1ozb6IqxHcqZltdR9R2if0eR
    P3D5a3sAI+tdX5CZcH9hzj8KzbVWMHh6AJgm2nj8EBdtZGhbVE+dalvrNm0jA6VR6wUGgu
    Gfy6EYKTdmTuGkhTljMGlX+fbsnmFUlPehFP2/KKyEEoHAy0TCW97UJdbcJMphh1TMSDhV
    lmR40Y9CWjKAnnhr6/uv9lyrMy6zuJofFc1uD7whyoeZn6fKYNUGYoH+m1gXzRKaspeyEk
    HnWEq27BqhxBuWg+trsSkyftFId2HtxDZERZcwLfQ2XqM1FCSXr6GoVo+UTVni2aQ3zO7x
    nenMMenxwgRmFaQhhoIDm2lxRgrqOrbPNL3HRGdgO6ngPlW6N7u6On7lULOg
X-ME-Proxy: <xmx:qZgQa6I_A4Ok6fRElrlNeI0Ypu7qFsztn5h2w38Ftm_gqc4O9ammTA>
    <xmx:qZgQa7EhrMID5YtJnGvISJL9yv_pq0zzhWXsiHe9z9rnt4olB_yIcw>
    <xmx:qZgQa8pJU7R3i6tuXNy3U7olxe4ZkKhoz5PMU9lwZKYeerj8oVex6g>
    <xmx:qZgQa8SZjqns83wyZkE4S4nwiFf-uX4cbYgGkXeW8RTap4bPwliMhA>
    <xmx:qZgQayreVjfWAURviUSnXsLUsKqkBKphn_7OHqtWATz-wyufFGwby61o>
Feedback-ID: i8b11424c:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 2 Dec 2026 17:16:08 -0500 (EST)
From: kristofferhaugsbakk@fastmail.com
To: git@vger.kernel.org
Cc: Kristoffer Haugsbakk <code@khaugsbakk.name>
Subject: [PATCH 06/12] t4205: test --diff-merges
Date: Wed,  2 Dec 2026 23:14:14 +0100
Message-ID: <test_--diff-merges.df5@m5gid.xyz>
X-Mailer: git-send-email 2.56.1.5.g155936fbb2a
In-Reply-To: <CV_diff-tree_NUL_termination.def@m5gid.xyz>
References: <CV_diff-tree_NUL_termination.def@m5gid.xyz>
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From: Kristoffer Haugsbakk <code@khaugsbakk.name>

There are no test cases for diff output on merge commits. Let’s add a
few. In particular, we need the 'log --diff-merges NUL terminated' to
test this code path according to the previous commit.

Signed-off-by: Kristoffer Haugsbakk <code@khaugsbakk.name>
---
 t/t4205-log-pretty-formats.sh | 57 +++++++++++++++++++++++++++++++++++
 1 file changed, 57 insertions(+)

diff --git a/t/t4205-log-pretty-formats.sh b/t/t4205-log-pretty-formats.sh
index a9a470606cf..ece4def4cfd 100755
--- a/t/t4205-log-pretty-formats.sh
+++ b/t/t4205-log-pretty-formats.sh
@@ -215,6 +215,63 @@ test_expect_success 'NUL termination with --reflog --pretty=oneline' '
 	test_cmp expect actual
 '
 
+test_expect_success 'setup merge' '
+	original=$(git branch --show-current) &&
+	git checkout -b merge-branch &&
+	git checkout -b f &&
+	echo on-a-branch >feature.txt &&
+	git add feature.txt &&
+	test_commit --no-tag on-another-branch feature.txt &&
+	git checkout merge-branch &&
+	git merge --no-ff f &&
+	test_merge merge-commit --no-ff f &&
+	git checkout -b f1 &&
+	echo on-f1 >f1.txt &&
+	git add f1.txt &&
+	test_commit --no-tag f1 f1.txt &&
+	git checkout merge-branch &&
+	git checkout -b f2 &&
+	echo on-f2 >f2.txt &&
+	git add f2.txt &&
+	test_commit --no-tag f2 f2.txt &&
+	git checkout merge-branch &&
+	test_merge octopus-merge --no-ff f1 f2 &&
+	git branch -D f f1 f2 &&
+	git checkout "$original"
+'
+
+test_expect_success 'log --diff-merges' '
+	git log -1 merge-commit >expect &&
+	echo >>expect &&
+	git diff merge-commit^1 merge-commit >>expect &&
+	git log -1 --diff-merges=first-parent \
+		merge-commit >actual &&
+	test_cmp expect actual
+'
+
+test_expect_success 'log --diff-merges NUL terminated' '
+	git log -1 --format=%s merge-commit >expect &&
+	git diff merge-commit^1 merge-commit >>expect &&
+	printf "\0" >>expect &&
+	git log -1 -z --format=%s --diff-merges=first-parent \
+		merge-commit >actual &&
+	test_cmp expect actual
+'
+
+test_expect_success 'log --remerge-diff octopus merge' '
+	git log -1 octopus-merge >expect &&
+	echo "diff: warning: Skipping remerge-diff for octopus merges." \
+		>>expect &&
+	git log -1 --remerge-diff octopus-merge >actual &&
+	test_cmp expect actual
+'
+
+# Later tests depend on what tags you have
+test_expect_success 'setup: clean up --diff-merges' '
+	git tag -d merge-commit &&
+	git tag -d octopus-merge
+'
+
 test_expect_success 'setup more commits' '
 	test_commit "message one" one one message-one &&
 	test_commit "message two" two two message-two &&
-- 
2.56.1.5.g155936fbb2a

