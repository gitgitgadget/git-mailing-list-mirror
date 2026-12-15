Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797339932;
	b=WYsKDJ494xFWRr7GU2sIX+mFHtXZnLn1ZyBleQN52Z8ZCykNs+MJOPVj6kJDiFay5tMz
	 RGvwuqMY5nS+WL82k1fYmzRmfRmr6fbkUe8P3iuoykF/3JJBqFFh0l36ktMQtpENBPWSM
	 lof785DyRxDcTa6L0MbhsbUnjaOsm+583LxNjTF0o0402aH7HEOQvNvc5GmoovOo9BEiT
	 oD2gOGDr1phr2bNDb2dSUayeP6dkzbbctYWBEmt39Oizzp1ernxCdCvnrmyLN+Zjxd1lU
	 DsmBqJQwkib1HdualR5uC5QDuqF4z+ZKQl4SjTCF15E/aIDHd4s6r1gNG06os9687iA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797339932;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=sY1VlcpKHnlcsEhyr0KqfRV1c1ZeBHTD5VE9cH1Ii9g=;
	b=2fI0T7yJVeFU7E9ykoO6nMC2WerJjcb0Rc/M5HlFySzhm2q2NyUcOvlVKsrOMDK/uWiD
	 Nj7bryc07semXQT7uVUgtUeYDrRKlibjv87wYelG0kgaMBTsDwAv8q47ANimGoAwOZemH
	 MLxSa0g9IWaz0RrKj0Hj/53kqo2bCazf/7tPLKUS7mH3le9JkY8NUaEGZT1v8yAq4xjcO
	 JYu1QJd0NrdMkxbqU2oxhJh6Kgi7pfJqwn+C1/UVxJ9EivAoQSghVLU/1GE3fLFWjxXNn
	 UnGGyrflzPOOLMEIUKZ4JFediRJEGr0w0OJw0JqlzCrdUIoMfLxT6Dpk8jEOrhKOQhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rdkoXvr2;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFC6D606A31F
	for <git@vger.kernel.org>; Tue, 15 Dec 2026 13:05:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BFC6D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rdkoXvr2
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bbcb9bccf6so9558775e9.1
        for <git@vger.kernel.org>; Tue, 15 Dec 2026 05:05:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797339930; x=1797944730; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sY1VlcpKHnlcsEhyr0KqfRV1c1ZeBHTD5VE9cH1Ii9g=;
        b=rdkoXvr201d8ADC0o0hImFiNmqZA7diUYMss1+wfiUdGg5Y0I6bzJXT7WvcU4hKwEO
         qOoeixbLvrnSaiioE6yz1udA4Wc3WEzIr5KhSf9zziax25hkZ1Bcdhu6hQV/BPlOe1+Y
         +PGWN7QGn2oQYEsQ9nfPcERIxDev6wGth9BrONKj7k/b1OPjSKun6qx6OoFgYVqWD83O
         ssKhNmbpCcramMs4bXwej8NKxUArlvlreOsu7raaH6f03IJAFKWFgd0NXI1L52tDNcD8
         Jyg/CR1OLuR4wrzTUGb3khTISCs/QNd5sx3wWPiY6pHLNkxeKRqsfTS3p8r1i5CYDYoi
         Exew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797339930; x=1797944730;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=sY1VlcpKHnlcsEhyr0KqfRV1c1ZeBHTD5VE9cH1Ii9g=;
        b=jE9OFOTEfPiPCVPElwp5XcwxfcKObgxYSX9ocuuL4vUFDhS0uDJXlsSIX5ZTqRp/5o
         trWLLVs7GehdyORmyTpH53Sg7sD0j8PPjoAZVs5qAFITgxp7c75Gh5rb+zoAL9WdWtGT
         M9HywiCOk7Nop+K8CdfHVsYD0+lsJZxWt+Z78hxq9LLfcIpl1YmMyPfVsWB4JlF7DNpQ
         L0KK6xpCAq10ssDx96Jn+jL1HAvcilY1j6pxuz/CQfjKf1gSGOMfCdoQDcNEK4CMSkUq
         NZkIrzcIh13W2ikNt62hV5emp5udmgmnPrmPFubPe1cFglzewkznwwQb7+reJqjebd3N
         kzjQ==
X-Gm-Message-State: AB4q+uHQwhJt0UUCT5m8WoBym9hTlZyUKkIZqwOOcv5ynkZ8oUHOhlHm
	967+zq+Ecap7UjrbcW1lApow8fN/fCwD5U0dA7cDsWtqwVvs3r6XOKe/99xFSA==
X-Gm-Gg: AZFdTZft8TrOurYxJ2K4qLsYkE/jP9zYm+d7nIKdyWMH0GjVkAnEohua5YiJVOZuZ2B
	wexM/RSExW/NQV5X3rrSDrFJPrOlJwSC3067PqwQHTJBWdXzS+aFxqXfI0+ghfWTWQCzOFIjb5k
	fNESrfEA+rUNDTp8YbUhzmJOFZg1bAP6xK/w33a4AMSY77a3zMhepiZ1s0Yy44IOabVB9WfHmgx
	4TPjaxhC2kq4q0aeffZGI3QFzWaCEG5yKMxMN1Kijd6xpOD0EVbb/U1S+JvpJzZoXUeKIp4vsKp
	yuZjJyyCxN6Zy1rhgO01gzGPLWwpyooj2TXF79aCQ6uz8D7SZ4NiGuWRm7Lt35BzZqI1Qk0aKKT
	89lUQv/d5qhCq4U8Vkp+yRZ0ehTbKjDIhEa0eI4yoF/ZfsuyLkjLnmPTAt4PdoHuJDs1bDLJxkW
	ZoK8PHiy5zW9tca0Qx0/9cs88CE2ojMfoUO6S8sEpo3t2JuoOInoKU8xbTIwloxTUWhyUJOu7i3
	1fYjMEsap628YD3ke3aJUVt9A5m4vIuK3L/O4cmY5xrv3puoaBo7zLsZnTdJHVv/sQrFytK0yDl
	1zY4HXT7L3df/W/CS73PftNC0p8s553atjUiSRehbjcWvIKfH83FgYYjUdwx7msKOYlDnAd53he
	+VTRrSvu6HqvUswhX3ebB/1nxgdsas3tgebZ9iL7CcWPASi6RxcrOvpYjACVSjOiJnO6lkcPJ4R
	uM1wZP/XDLeAWWv4EG6hdvZkoKGpr1vYgZYW+Zs92u6hikYvya3BnA4qX/FIgZDAzXbwXYB3JPT
	nRCjQVHVA==
X-Received: by 2002:a05:600c:4f86:b0:4a1:88df:8a2a with SMTP id 5b1f17b1804b1-4bd8b92c9e3mr43612105e9.13.1797339929938;
        Tue, 15 Dec 2026 05:05:29 -0800 (PST)
Received: from christian--20230123--2G7D3 ([62.35.114.108])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897b559fsm69948785e9.13.2026.12.15.05.05.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 05:05:29 -0800 (PST)
From: Christian Couder <christian.couder@gmail.com>
To: git@vger.kernel.org
Cc: Junio C Hamano <gitster@pobox.com>,
	Patrick Steinhardt <ps@pks.im>,
	Tanga Joris <tangajoris@gmail.com>,
	Elia Pinto <gitter.spiros@gmail.com>,
	Christian Couder <christian.couder@gmail.com>
Subject: [PATCH v3 1/3] notes-merge: use size_t in write_buf_to_worktree()
Date: Tue, 15 Dec 2026 14:05:20 +0100
Message-ID: <20261215130518.2584405-6-christian.couder@gmail.com>
X-Mailer: git-send-email 2.98.0.rc0.56.gcff5349da8.dirty
In-Reply-To: <20261215130518.2584405-5-christian.couder@gmail.com>
References: <20261214165047.2377520-4-christian.couder@gmail.com>
 <20261215130518.2584405-5-christian.couder@gmail.com>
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

The write_buf_to_worktree() function in "notes-merge.c" has an
`unsigned long` size argument, while its two callers from that same
file:

1. write_note_to_worktree(), and
2. ll_merge_in_worktree(),

both pass a `size_t` to that size argument.

Since c6a4629e32 (odb: use size_t for object_info.sizep and the size
APIs, 2026-06-15), the first caller reads the note into a `size_t` size
before passing it on to write_buf_to_worktree(). On LLP64 platforms
like 64-bit Windows, where `unsigned long` is 32 bits, a delete/modify
conflict on a note of 4 GiB or more therefore silently writes a
truncated note into NOTES_MERGE_WORKTREE.

The second caller passes the size of the ll_merge() result, which is a
`size_t` since 81db32ddce (Merge branch 'jk/xdiff-size_t', 2026-10-15).
That size cannot be truncated as since 1c93cc03ea (Merge branch
'kn/safer-mem-arithmetic-in-xdiff', 2026-10-16), xdl_do_merge() errors
out if it is greater than LONG_MAX.

But we want to get rid of that `size > LONG_MAX` check in a following
commit.

To fix the truncation issue with the first caller and to prepare for
getting rid of the check, let's convert the size argument in
write_buf_to_worktree() to a `size_t`.

Signed-off-by: Christian Couder <christian.couder@gmail.com>
---
 notes-merge.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/notes-merge.c b/notes-merge.c
index d361e70a48..4b010bcfc0 100644
--- a/notes-merge.c
+++ b/notes-merge.c
@@ -310,7 +310,7 @@ static void check_notes_merge_worktree(struct notes_merge_options *o)
 }
 
 static void write_buf_to_worktree(const struct object_id *obj,
-				  const char *buf, unsigned long size)
+				  const char *buf, size_t size)
 {
 	int fd;
 	char *path = repo_git_path(the_repository, NOTES_MERGE_WORKTREE "/%s", oid_to_hex(obj));
-- 
2.56.0

