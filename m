Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796666606;
	b=qtYzHj2Bty19wKYz7fSNUsigpWeb3KRB1r7qkmqGxf5NcUSwccCnVjU77zZ4B9EJvNDl
	 I7/tNaClH/a7C/xpo5l2tkYhWUogFnm8TegkIL02UfzQtYWyoyopTm4q1cA5CGDxDXPEW
	 OXwQ7t8Dhr4pFYoc4h/koYZ55N0kUAHEsSu9AvsYm0o8ygsYFMaHEocyeEE5A2Fi6nxCZ
	 yMSxrQJgLZ/mEf/8td5xxcVwuxR4/IbIjUjLFr1jbiAQroeafjmErs9UfPnjlLJ6ciRLC
	 e37Ej36D8n3zWso5uWbi555xmV1iBVOYbj0IQe1HHeUn6R2unoBEErNWMtdQ75oz+bQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796666606;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=P6Gf02SDAaAH5ES4ArsdNbGzE2Ac0AroMN3Y1DmiI5A=;
	b=w5Jb/O4QPYRLP4sIj3MOKv2qgZGzK5v8WwqrB8KqA3Z+ppOswWo6X0JdBcZOwB3AA/MG
	 hQkjmX5lygvI40JYSzWE3IpgGp2ZhdFEycQcgfY1IqeVP8eFn9FV4p/KKfOg6xWSsl2E/
	 u2JjgPKUNlU/ISUNn1kR4mS+/EMxX8mLGZHy6pStfC2o4T2P2WjVUREZCjsIVLgS6IgP/
	 oTQr4NhJ+FYTmguM8LNgYy2XaNrXjJz3HBS5/NdYwzadbnL3nZOoPDp8JqKUzTQno/zMJ
	 Qo81iKWeZhCsLfNxox0US4yrI8AGNJ9cmjremrWR42nk3DcMTCyS8iTmfGOnrFfF+KQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oHmn7UpI;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 673BE606A32D
	for <git@vger.kernel.org>; Mon,  7 Dec 2026 18:03:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 673BE606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oHmn7UpI
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-38190551625so4735620eec.1
        for <git@vger.kernel.org>; Mon, 07 Dec 2026 10:03:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796666605; x=1797271405; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=P6Gf02SDAaAH5ES4ArsdNbGzE2Ac0AroMN3Y1DmiI5A=;
        b=oHmn7UpIXbrFRneNi86WHou9kCZwYIhd3rRXnCozVevfMU6AYm7nKle4f4EVf077b2
         Ssmn4YZLR2DW8eujCBa3e/BWUO5M+eBhiNtl6ZhXyOvNePBr6aIlW3oC9vXhqFvEf22A
         46J5OqzVZbU2ixKYcciLT+gKrdQ9r+dcbq1WeguNNqqWNp8zHjNZEQnO6ZLCQPAVsXsX
         YjddYVvOkvJyByY2jj/s6Mk2s+sy+o1O2JslI2ddmCj84leFNnRdty/4ALaGOKhgXkAw
         kAprXEajufMQL2WaTHPCom1ZnDVGe6xFfXGOYebLTJu7UW1ZDzfCYEIFrFu8bVA/PTTQ
         6+og==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796666605; x=1797271405;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=P6Gf02SDAaAH5ES4ArsdNbGzE2Ac0AroMN3Y1DmiI5A=;
        b=edv/GtIvG6YXTIupHoUbxODsEmmoWDdL+quBapwt3FhWT/VKeX1SRHLpF+ydFwIk2q
         bHvUAEN97rFj7STWUl+scBeWC0EtQMxLMwdzOknAgg1wwcdKcsPIzKLta9vW/oCNG/TW
         jLINVLNq8nerHOrNxd6j/JPknbk4Q3atfxq1qHu9tbl9xWVd+7XOs78YFGIeuSd5UioZ
         YBX1WZTb27kp5WGB4hIgZ+4Mc60zm0ny8tjYTBF0UhFhF/Jdp58NKc5n/gPouNBmowpq
         dF3M45LNeKdozOAWTKSTeZ7wHqhq8CA/HcfRaVUPWeTpxUweNIPea+Zgg3x4ungJkBxl
         6kFg==
X-Gm-Message-State: AB4q+uGFsRc7bxu+naRsoVUY6ImL/rP6DhQl4A/xMCnYRpaDxY8dQKvq
	v6JtdYcDrvbm8AfVT3FheLiybKnBO5tdo04RTc8UKSwPKuxHxSm9eexhyfZq8f5ARTM=
X-Gm-Gg: AZFdTZfi4jgPvptZ0FNnFWC28NysVe85IfDJAJmpCWFAjar0udGT7FO8B+oCD49vZOb
	qgadsn6m4txLn+r3qv4VfdOnbpMcBH8oteoeNyvWe+EcFFBacJIdAGUntyP6gpF1f5BFWUaK+rY
	PwoKB7w2oiNkv8T05ryQ9HsAuK7FvGzPVZKsTnQ0zDDIGOHrjTOz+33yxZ4j65PyXU2equbZXAK
	ToD2BiPXUmTSgeJQyNntVUN0B3lLhDjWM1IdN60+qWSr8bf8vAsWMe5PQZPB/VpxVpo15SXNoao
	FbwNd2tG0CYRKr+zDmso/c/LNUQkvisI1FEvYLiDNJmKbeln0GsopoIGWBajMK4eoOshttNCTet
	b+nxHYQW68EwXUDD2q/gqKmrOFBgH32vYfDZK7xIlWri4fDFJ4MIBQ/Wk2XAAIyBjzyTlq2SpDr
	fGealljXhygeMU6exmDNiup/YCLedOeXpbT2F03Wm46xHD1VTbtrjmO9DOknMvp9c/eqdALEa+6
	61kUG4FOdH9qi/yJHnaTuk767lPZELSRmPyUCyU/B+Pr9Bj+U5ZUrw6y4fShwqTKSH6Jce66AO5
	spLIhSSu+JpOYAKn4hZJlLGDM01uJsCM6MpGX+f06u5KplHJgFbt6fPKc3hNtZ3zKsCT+bgZjws
	Sr3Ocw0L9VNOKObDFG2CRwA==
X-Received: by 2002:a05:7301:9c90:b0:376:b957:bfb with SMTP id 5a478bee46e88-3875218d7ecmr17452046eec.17.1796666605332;
        Mon, 07 Dec 2026 10:03:25 -0800 (PST)
Received: from localhost.localdomain ([2601:645:8100:18e8:644a:899:33c4:f73b])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875220c35asm46067817eec.22.2026.12.07.10.03.24
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 07 Dec 2026 10:03:24 -0800 (PST)
From: Aman Ganapathy <amanganapathy@gmail.com>
To: git@vger.kernel.org
Cc: Junio C Hamano <gitster@pobox.com>,
	Patrick Steinhardt <ps@pks.im>,
	Aman Ganapathy <amanganapathy@gmail.com>
Subject: [PATCH v3 0/3] refs/files: sync symbolic refs to disk
Date: Mon,  7 Dec 2026 10:03:16 -0800
Message-Id: <20261207180319.75257-1-amanganapathy@gmail.com>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <20261207050325.23756-1-amanganapathy@gmail.com>
References: <20261207050325.23756-1-amanganapathy@gmail.com>
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

With core.fsync=reference, symbolic refs like HEAD are never synced, so
a crash shortly after "git checkout" can leave HEAD empty. Patch 3 syncs
them in create_symref_lock().

Changes since v2:
 - New patch 1 adds test_trace2_counter() next to test_trace2_data(),
   and uses it in t0610 and t5351 in place of their copies of
   check_fsync_events().
 - The test in patch 3 uses it as well, instead of adding a third copy.
 - Patch 3 passes fileno(fp) to fsync_component(), as Junio suggested.

test_trace2_data() can't be used for these as Patrick suggested, since
it only matches data events ("key" and "value"), while the fsync
numbers are logged as counters ("name" and "count").

Aman Ganapathy (3):
  t: add test_trace2_counter() and use it for fsync checks
  refs/files: use the fd we already have in write_ref_to_lockfile()
  refs/files: sync symbolic refs to disk

 refs/files-backend.c            | 10 +++++++---
 t/t0600-reffiles-backend.sh     | 12 ++++++++++++
 t/t0610-reftable-basics.sh      | 23 ++---------------------
 t/t5351-unpack-large-objects.sh | 21 ++-------------------
 t/test-lib-functions.sh         | 14 ++++++++++++++
 5 files changed, 37 insertions(+), 43 deletions(-)

Range-diff against v2:
-:  ---------- > 1:  0ec51e6fa5 t: add test_trace2_counter() and use it for fsync checks
1:  ec6de8d2c5 = 2:  e36a442c7c refs/files: use the fd we already have in write_ref_to_lockfile()
2:  d7377c5496 ! 3:  05a7a00172 refs/files: sync symbolic refs to disk
    @@ refs/files-backend.c: static int create_ref_symlink(struct ref_lock *lock, const
     -	if (fprintf(get_lock_file_fp(&lock->lk), "ref: %s\n", target) < 0) {
     +	if (fprintf(fp, "ref: %s\n", target) < 0 ||
     +	    fflush(fp) ||
    -+	    fsync_component(FSYNC_COMPONENT_REFERENCE,
    -+			    get_lock_file_fd(&lock->lk)) < 0) {
    ++	    fsync_component(FSYNC_COMPONENT_REFERENCE, fileno(fp)) < 0) {
      		strbuf_addf(err, "unable to write to %s: %s",
      			     get_lock_file_path(&lock->lk), strerror(errno));
      		return -1;
    @@ t/t0600-reffiles-backend.sh: test_expect_success 'deleting root and packed refs
      	)
      '
      
    -+check_fsync_events () {
    -+	local trace="$1" &&
    -+	shift &&
    -+
    -+	cat >expect &&
    -+	sed -n \
    -+		-e '/^{"event":"counter",.*"category":"fsync",/ {
    -+			s/.*"category":"fsync",//;
    -+			s/}$//;
    -+			p;
    -+		}' \
    -+		<"$trace" >actual &&
    -+	test_cmp expect actual
    -+}
    -+
     +test_expect_success 'symref updates are synced' '
     +	test_when_finished "rm -rf repo trace2.txt" &&
     +	git init repo &&
    @@ t/t0600-reffiles-backend.sh: test_expect_success 'deleting root and packed refs
     +	GIT_TEST_FSYNC=true \
     +		git -C repo -c core.fsync=reference \
     +		-c core.fsyncMethod=fsync symbolic-ref HEAD refs/heads/other &&
    -+	check_fsync_events trace2.txt <<-EOF
    -+	"name":"hardware-flush","count":1
    -+	EOF
    ++	test_trace2_counter fsync hardware-flush 1 <trace2.txt
     +'
     +
      test_done
-- 
2.39.5 (Apple Git-154)

