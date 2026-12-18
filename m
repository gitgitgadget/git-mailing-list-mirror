Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797617297;
	b=mCRVBlnm21/V8prKIiAHWQzG8mK5L9d6coO+1XEz4ZHZz6ukjQi9IHIrOP7SLKPB/3M8
	 DwtYYsNXIulsH4zcDS74eGcaRo5p+Vt7pWZEXAcUDKvG7K00wMMbYtYKW0t9zPZGP4gZH
	 CuDb72u0H9vq8b0EbhKKwIUP6kCnmUZzxWgxzR2FaGUZ0BZE2ZYzfIK+KJNU/K0/210+o
	 E01oDR/0KRnNCrXlQ/Xwiifd+qYJjJhC2bulZbrw+Mvsy7QjOuNir1N8cGDKOplZGphWB
	 rtCLVRLBo/96o4F9FQEKkh62Wlg8DlRySUQylyn2/CCkN4v/mR3Sar7z3ThGj4TR7ww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797617297;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:In-Reply-To:
	 References:From:Date:Subject:Fcc:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:To:Cc;
	bh=LHptOupR6FjUhBXj+5zXFtdn14GJwPahpzS4WULsB0o=;
	b=CK8P3yGcfvkM8FPiScruG+oNPFvC7Aqxvawr+AHldkRE4JgJUurD8Bt9KJQPJwSZ7ca8
	 LlSRCd9fF28M6g3hNdoqHmD7h4g5mK1kqdutVgjYlgrVmj8hjUopckRX0e5kMGBvu+cbx
	 CnUEa0yC5/6f2s6tY8v1RNBXTNy1sjuYe0kGlFkFB2poZTXzWgW4MnXKQc8sEpht3iO6M
	 LLsV5p8bKydA2n77DySUdK5n2eb8kFOPB7cSw0cBkvT2AgVzsk/H8ZJztXlU4SoSG/0el
	 /w/9cs/Ug4YJei6Y87gjX0CSmNHdi5pLUUex7TiYeJGUZWbfC70RzpGHixV8FDUx1qg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=I8tqDEIq;
	arc=none smtp.remote-ip=209.85.222.180
Received: from mail-qk1-f180.google.com (mail-qk1-f180.google.com [209.85.222.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D50D606A32D
	for <git@vger.kernel.org>; Fri, 18 Dec 2026 18:08:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D50D606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=I8tqDEIq
Received: by mail-qk1-f180.google.com with SMTP id af79cd13be357-94caa6bc4d1so298584485a.1
        for <git@vger.kernel.org>; Fri, 18 Dec 2026 10:08:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797617296; x=1798222096; darn=vger.kernel.org;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=LHptOupR6FjUhBXj+5zXFtdn14GJwPahpzS4WULsB0o=;
        b=I8tqDEIqH1AxxVBOCgDtH8eR2Mu/HPjkTVjeT2+UmLVEvzZO32itNnsjBVL6jCFwOP
         Y8f4IiNs5pE9j4l1MUxF8oW+OeSFYENAcibLNq0t9PsTsftY2p0GTjCpycVHiVyhbWCE
         vd6NF30TWsqgMWzI39ip9Tr5iWq7jn0h93bzeTQo94lt6t1h7WjuYaG4dda76TrEnF7I
         3hvEeLwQaqE7WqQU1i/MyMou3vXlYWeQrAKMdZibCgkroYsSIlFjP4VDt72WX4FdTHsu
         R7uUfK8PrSwkzw2UTYFq+ant0d+4gJ14gMWxFc+rS6dek5TZ1ZFkVPPad8hlRMpg3FLB
         +sDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797617296; x=1798222096;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LHptOupR6FjUhBXj+5zXFtdn14GJwPahpzS4WULsB0o=;
        b=Z1wA/wlli94+EuZK484NQ3UltFddJGftRTAbHsWPTKKdapFZ3ei4pj0OZT4WcQB2bF
         JCiMyzBzUZT0CrLapSOceKvOUduhQ8IFY/Q3L2W54tqaFS9LkAK+ceS9cjpb0XGvf1nt
         qUfxZx18ie24UmCzrhlMaZ8DmvwXuLFmlp8h1p+yv1OZFQGmprlD8/Jzhm7Sfs4SPe91
         pZ8fX7k8u8kLlFYoUhkolvr+jJp9ZuoNtMQ+3N05GvKACeXTScOnBNLNoX9FB+rrXLIw
         iB0pK2Vbvxx18T6Z0QvvDtzg6kf8dSNncaEW6LSlLQOvm6W7vMMyFrp9RJaY2KZJoktp
         ftnQ==
X-Gm-Message-State: AB4q+uEQEpWAa2+ZqF0IvOGZ3S6QAKcBKhOeFVg7gPapk4JLMrn/7/N0
	VP/h4qXvsddoOSphamn6jMsTcd+aF8YjqEknr0TOwj7ETdPjIBQ2Ye9EQnozvw==
X-Gm-Gg: AZFdTZcLDagujYE2ocX5uhBh9+zyg96d29O/Ly7ivAjif+JO7T+SXYyfI9autvYURYC
	kckyaBHrQRefIjTCchyJdfWbmWaV/klGwXNaT9zxpOVTbLNUVSSKUL/5c0MN2m9sKX3NmJjBiMb
	6rCw5j06AE9xf5UgfbjEPsrzIibFiTnbWwPaRs7sZsSj984YcpGegHlBaxa6XhhTWnNdlxIodwS
	CgvKlPbeqjd0poCKPF+AJtYsEIcZ/8JNETjHxKdqUr868zCJdH2RRqVIvrYgVzrv4eovLkl5cwM
	lp4J9GYI6nGYuy6VC71tUx4nyWumwa1bJqxQpcGGqY4UZBqoHCx2PCi2aQQHbnl9GylMdS8sMaU
	OwTrGdr4rQD88Z73HlI3AwgLfXViLjuEhGFUXJWspnpa+P+oUviOQWFHyT7pwCpAoWarL2uDe34
	SwFrngkCWwok4AGZpUXiehxQEa9V64N88lstXdvsujFzgeVUJsVFBDgFKPYhO5is5HRZ3CIhAl0
	5Y5Yw+96IzfIIjBOB6Ox1mwnDUGLIBr4X989R+3vrMOl4V9FVzU8PC4DZFBjF3FaO5BJ0pstOPm
	H5sXg/RTSscS2P8I2vXt1WhatwZ6bIfgUl1AhXiItde1SKvUyMaMIqU=
X-Received: by 2002:a05:620a:4542:b0:94b:6ca:dfb6 with SMTP id af79cd13be357-94f129b22f6mr1169777185a.44.1797617296043;
        Fri, 18 Dec 2026 10:08:16 -0800 (PST)
Received: from [127.0.0.1] ([172.172.198.55])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94df6075427sm603133285a.17.2026.12.18.10.08.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 10:08:15 -0800 (PST)
Message-Id: <pull.2522.v2.git.git.1797617295150.gitgitgadget@gmail.com>
In-Reply-To: <pull.2522.git.git.1797274999747.gitgitgadget@gmail.com>
References: <pull.2522.git.git.1797274999747.gitgitgadget@gmail.com>
From: "unlinkedbyte via GitGitGadget" <gitgitgadget@gmail.com>
Date: Fri, 18 Dec 2026 18:08:15 +0000
Subject: [PATCH v2] credential-cache: do not return expired credentials
Fcc: Sent
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
To: git@vger.kernel.org
Cc: M Hickford <mirth.hickford@gmail.com>,
    Junio C Hamano <gitster@pobox.com>,
    unlinkedbyte <ygm03@protonmail.com>,
    unlinkedbyte <ygm03@protonmail.com>

From: unlinkedbyte <ygm03@protonmail.com>

git-credential-cache keeps each credential in memory for a limited
window of time and relies on the daemon to forget it once that time
has passed. Each entry's expiration time is computed from the wall
clock, but poll() (which acts as the expiry timer) measures its
timeout against the monotonic clock. On Linux, that clock does not
advance while the machine is suspended, so a suspend/resume cycle
pauses the expiry countdown, and a credential that should have been
dropped while the machine slept survives.

After resume, a new connection wakes poll() before its timeout runs
out, the daemon serves that client before calling check_expirations()
again, and lookup_credential() only checks whether an entry matches,
not whether it has expired. A cached credential can, therefore, stay
available well past the timeout the user configured.

Make lookup_credential() skip expired entries, using the same
comparison as check_expirations(), so that lookups check every entry
against the current wall-clock time and do not return one that is no
longer valid. The skipped entries are removed by check_expirations()
on the next iteration of serve_cache_loop(), right after the current
client has been served.

Signed-off-by: unlinkedbyte <ygm03@protonmail.com>
---
    credential-cache: do not return expired credentials
    
    Changes since v1:
    
     * Reworded the first paragraph of the commit message to make it clear
       that the "window" is a window of time, as Junio suggested.
     * Mentioned in the commit message that the skipped entries are removed
       by check_expirations() on the next iteration of serve_cache_loop().

Published-As: https://github.com/gitgitgadget/git/releases/tag/pr-git-2522%2Funlinkedbyte%2Fcredential-cache-expiry-v2
Fetch-It-Via: git fetch https://github.com/gitgitgadget/git pr-git-2522/unlinkedbyte/credential-cache-expiry-v2
Pull-Request: https://github.com/git/git/pull/2522

Range-diff vs v1:

 1:  b4a79e75fd ! 1:  dce2e652ab credential-cache: do not return expired credentials
     @@ Metadata
       ## Commit message ##
          credential-cache: do not return expired credentials
      
     -    git-credential-cache keeps credentials in memory for a limited window
     -    and relies on the daemon to forget them once that window passes. Each
     -    entry's expiration time is computed from the wall clock, but poll()
     -    (which acts as the expiry timer) measures its timeout against the
     -    monotonic clock. On Linux, that clock does not advance while the
     -    machine is suspended, so a suspend/resume cycle pauses the expiry
     -    countdown, and a credential that should have been dropped while
     -    the machine slept survives.
     +    git-credential-cache keeps each credential in memory for a limited
     +    window of time and relies on the daemon to forget it once that time
     +    has passed. Each entry's expiration time is computed from the wall
     +    clock, but poll() (which acts as the expiry timer) measures its
     +    timeout against the monotonic clock. On Linux, that clock does not
     +    advance while the machine is suspended, so a suspend/resume cycle
     +    pauses the expiry countdown, and a credential that should have been
     +    dropped while the machine slept survives.
      
          After resume, a new connection wakes poll() before its timeout runs
          out, the daemon serves that client before calling check_expirations()
     @@ Commit message
          Make lookup_credential() skip expired entries, using the same
          comparison as check_expirations(), so that lookups check every entry
          against the current wall-clock time and do not return one that is no
     -    longer valid.
     +    longer valid. The skipped entries are removed by check_expirations()
     +    on the next iteration of serve_cache_loop(), right after the current
     +    client has been served.
      
          Signed-off-by: unlinkedbyte <ygm03@protonmail.com>
      


 builtin/credential-cache--daemon.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/builtin/credential-cache--daemon.c b/builtin/credential-cache--daemon.c
index 65cc619bec..4e37260cfb 100644
--- a/builtin/credential-cache--daemon.c
+++ b/builtin/credential-cache--daemon.c
@@ -35,9 +35,12 @@ static void cache_credential(struct credential *c, int timeout)
 
 static struct credential_cache_entry *lookup_credential(const struct credential *c)
 {
+	timestamp_t now = time(NULL);
 	int i;
 	for (i = 0; i < entries_nr; i++) {
 		struct credential *e = &entries[i].item;
+		if (entries[i].expiration <= now)
+			continue;
 		if (credential_match(c, e, 0))
 			return &entries[i];
 	}

base-commit: 03b41523c576f26ad34085378717a0c1b287470f
-- 
gitgitgadget
