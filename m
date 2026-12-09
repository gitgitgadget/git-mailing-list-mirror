Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796849801;
	b=bcJ/zYT8vijuLXuVuiYwzcnp3sRuX72nOMB3OoD+PDl4bflyqISFrNpp82wvMKiGWdSu
	 8kBuZuINAxHEwoyZxh4sbdIbSzKxo84kQM0fwakG9Hk0y2VSCQ42DB8bot7+BAb/OkU8v
	 2ghlpZAjt383bB2iZ0qTKE/WNmOqULGpvI41XR7ZPKwvdJHczTqpYT5Fag+OXiqynmL9X
	 q7kQ491+t52UTf5WNpIyIXmCD2zsKgX3OgYbxE5tr6Wpp9vKBq8fx9A74DmZ7/Ut7zc/u
	 9DrrzIdvZTXf5t3hQtBWNLpsaJa1LABRaz0Tif7271Nuvz9baNQT8+QrMP4fh93ilrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796849801;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=tAMr9ceeWBbsieTZ4vMnTGjOp/c52k3hGz7ncEx4nUI=;
	b=V7tJFooVOgINvm25PC1uEMCBS+jeGhXGVOdaWi51b8lO5kzeE5k0MZeuppcfLUhyvcQz
	 N8XechXA84R3/EcZHGx6K1hIf9YNXzpNRwpX//Dz14mYHQhKFRMLdevsF/NvFvhn/d3Gb
	 R0OurP0M+tCPwqQ94EVFxuboYOCKD02DPjRi/J5cskYNoaRf4+xDgYTfTnHLU6k9IV4wc
	 VPKB03t3x9omS6EiqRocyCcfO1bLDskZyoW0sST4dYBu2WBhYSUnxU82QrZteEPivFHJ+
	 ULuA+W8UNgZK4BTThz72oiaxAhDm7rpXQ4hfb5EShOhCdw7A0g1ou8xQHSGu0mdOg4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fP7ur0eI;
	arc=none smtp.remote-ip=209.85.161.49
Received: from mail-oo1-f49.google.com (mail-oo1-f49.google.com [209.85.161.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BCD2606A31A
	for <git@vger.kernel.org>; Wed,  9 Dec 2026 20:56:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6BCD2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fP7ur0eI
Received: by mail-oo1-f49.google.com with SMTP id 006d021491bc7-70b875f6f1fso1284634eaf.2
        for <git@vger.kernel.org>; Wed, 09 Dec 2026 12:56:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796849800; x=1797454600; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tAMr9ceeWBbsieTZ4vMnTGjOp/c52k3hGz7ncEx4nUI=;
        b=fP7ur0eI7ia5JpdAREXOwwHRP1LZpcqcXbaub4T51cC+FAeC82Zml5zNCDXDWL+af7
         ANB9cCo/WFmZy1TG15vWcLZyvetlOSdxyFXIxiob4XvWrer6RF4WVVxqlFjnhjSEtKqQ
         zvRLRdQe8+hAMz6xdDUKvinELdazAtlRmqamaiDIJ0hMwovU5B80mk00eTKNCMkH/mYA
         553kZadSpXYJ6h+KTh/IzeK6ICpGHY4henxMuN912uip8wSOZTjyTBL9OVzVwSDAK0qY
         elxWdCMwd16mNfFEo+EDIYBBN7daBkYhdENIA3WwTLwX0hhDeVG5hyCU7RcO/hyxxjT8
         nKsw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796849800; x=1797454600;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=tAMr9ceeWBbsieTZ4vMnTGjOp/c52k3hGz7ncEx4nUI=;
        b=XHItbLZjDgxjqwN/rjN6jLZ48LbBHQhj6CD+cplk7Odzv/jX77lh26H1ZADYZLqHZZ
         TBFQR3CLTVCIPwKYVWWgKqWD5zAjihNyR0/DMopHvU8X5NM+UlSDm/Vu0b2KXhFF8GBW
         ukFyMBfOBIEKcBqvRylVeJmX2BHk4FrZSxkFqM2y9NxOxAMwqM+QSsEk5SMHs06wCjit
         A0riNXYPwgNCk1p0S8CqkVRlql36DpLqVpw5gFJPkalMvJhETWbbnoTh6WgN7VEBDgkH
         JPSV3LFBGgDekA3eYrPpbKE2QnT8LtbI+il8NvNeErtuq9k/UWLWTyMLgZi0dzgCl/IH
         a+IA==
X-Gm-Message-State: APuU4Z9B1Z/agge/ZfhQJL+hkWp4sjYGJaCCAnfLQFKn7e7hMtw7ntDH
	hv1vOkgDiL4j6uPBDq5ma0YXpGsuKACr+iAOLD/eiTSluxRKJaHYfmt2Mt21bA==
X-Gm-Gg: AZFdTZd/QuzRUC7k3N+eRLVifdnmqaC2960dXg8wEOMVPhwiiy8JRSZOWp1ZBOj7SUb
	y5TnuGMLNbgi11EoivD8CG5x62Ixf9UQRQR3zNimZath3tdxw5MnyvGPsJBtgkvLf2z0hAVzrTu
	72cJyg+XZusQchinGVQxiFNwUwwHyUcVZFo9qa6vj04RyIzfogdw1Lf8cY9ETIc5nPMoZVU5NUZ
	xlM5k8L807SNXlq5Waa4JvmxIXawYviDfCNbzjqvZhHoKJASrkXOATdio5zl1HQ8xNrDRXdImL7
	9Gy/K9NFKukPWlfXLDkZqtYY8t6DUjYlRfWsp9uOhJM2cruyll5ThauIJAVHia8Hk3KprRmJ7+o
	NfrLQM8VvUC8cUtnmd6/8OWzbKMKrPikRSW0KhR7cVEvkGzxJ4NwxcEYCtLpkSqmTjENLJTx3yR
	m7Pho1ge4B5uvezabgoaMJE/3dV3KSduutlVkbt1r2ADqoEC2jt4q50GzREI3hHKffN/1oYFnCk
	3sMRSpavPsjyYxrFexK8/mDtLX4lHSB12MVKAUvaJ4ZOyQgBn5jIErgeG3nNcn3EKaF5Yr3Zewy
	lv66f5rhNAjz5xPBZb5UY1nE/ov8BRsdsYmg28e3g1HCA7zSR6b2At+8jwpmue8Ld1ZeklcwjnD
	mZbTPOM/tc3jz
X-Received: by 2002:a05:6820:f034:b0:71a:e6e4:5557 with SMTP id 006d021491bc7-71c29a3d129mr3009987eaf.41.1796849800406;
        Wed, 09 Dec 2026 12:56:40 -0800 (PST)
Received: from jtobler--20250820-SHC54.localdomain ([136.51.44.64])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71c2ac67b49sm3317456eaf.5.2026.12.09.12.56.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 12:56:40 -0800 (PST)
From: Justin Tobler <jltobler@gmail.com>
To: git@vger.kernel.org
Cc: Justin Tobler <jltobler@gmail.com>
Subject: [PATCH 0/7] odb/transaction: support aborting transactions
Date: Wed,  9 Dec 2026 14:51:45 -0600
Message-ID: <cover.1796848278.git.jltobler@gmail.com>
X-Mailer: git-send-email 2.56.0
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

ODB transactions only provide a way to commit the objects written to
them. Callers that decide not to commit a transaction have no way to
discard it, and instead rely on the exit handler of the `tmp_objdir`
interface to implicitly clean up the temporary object directory of the
"files" backend. git-receive-pack(1) does so when a push is rejected,
and remerge diffs avoid transactions altogether by using the
`tmp_objdir` interface directly, which ties them to the "files" backend.

This series introduces `odb_transaction_abort()` to explicitly discard
a pending transaction and converts both of these users to it:

  - Patches 1-3 prepare the transaction interface. A failed commit now
    cleans up after itself, freeing a transaction is split out of
    finalizing it, and `odb_transaction_abort()` is introduced.

  - Patch 4 has git-receive-pack(1) abort its transaction when the
    received objects are not committed.

  - Patches 5-7 convert remerge diffs to use a transaction per merge
    instead of the `tmp_objdir` interface.

This series is built on top of dbf0ae4b031f (Git 2.98-rc1).

Thanks,
-Justin

Justin Tobler (7):
  object-file: clean up after a failed transaction commit
  odb/transaction: split freeing out of `odb_transaction_finalize()`
  odb/transaction: introduce `odb_transaction_abort()`
  builtin/receive-pack: abort transaction when objects are not committed
  log-tree: recreate temporary object directory per remerge diff
  tmp-objdir: drop unused `tmp_objdir_discard_objects()`
  log-tree: use ODB transactions to compute remerge diffs

 builtin/add.c            |  1 +
 builtin/receive-pack.c   | 18 +++++---
 builtin/unpack-objects.c |  1 +
 builtin/update-index.c   |  2 +
 cache-tree.c             |  4 +-
 diff.c                   |  6 ---
 log-tree.c               | 18 +++-----
 object-file.c            | 95 +++++++++++++++++++++++++++++++++-------
 odb/transaction.c        | 28 +++++++++++-
 odb/transaction.h        | 39 +++++++++++++++--
 read-cache.c             |  4 +-
 revision.h               |  3 --
 tmp-objdir.c             |  5 ---
 tmp-objdir.h             |  6 ---
 14 files changed, 168 insertions(+), 62 deletions(-)


base-commit: dbf0ae4b031f87a2770f0f1c1d9c7db24354236f
-- 
2.56.0

