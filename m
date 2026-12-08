Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796729743;
	b=5Voes93JMu+dx9SBPvYn2Nta4qiviMLHM0/YFU95jrUk5h1W0dwtpPB2qv9RdMLdeb+s
	 hzsUu57GX4yLKRLnN4LdSPz6uLVfwo0S5JaUd2LuaPYfoWZizG5Uc6Zm3xbglG8a9UzV3
	 w9qrI4grhRkfEGnjBdU46Eq06bS0VS3WfPFGkCVHG0pfAypsDVTNnOdDktwPak2Wu5ua8
	 BOdybyWGE8TSLhpv/g4Uy8s5kF0IRvgujMKIIJ71bo9OGw/JRKjO41jWguZRctg2ZB5ex
	 pHhviol2heKONPHhqh/Sj05QijslbmWqRK2/e8kAUIsBMT2x505Zfavh7xkyhLLAcWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796729743;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ydzVk9Rlt6QQ5hOQ6WVXHNwKvYgWw5Vu6+6ehu/VKOI=;
	b=h9nRdWQswFh/8KWd+zMuH4FrjElYZkcTJCDM2uPx/2Y0BDkyigPMUaJ2fEHkit8f4n0W
	 njXLlS247l1hmS4qOi39IfNrJqvZilEobesjb3EPVPMClVlF4ylNYHMb6RYmo7VFadkMK
	 Up1L5aGP5tnKustwXFEIeiSRJzdmRh+CKhNm53WT/bffwU1HQZb0mJ6FW6/Ouq3bfXm1t
	 LZWpWCJ2BiYm2Ki2Jh4S2BOw9kx4y8zwsCTil4sIq1JFswcjtgx9utUOuOtREjFDGOJGe
	 uJw5ApHhnTvVCH+3Ln8D36Q/F4g3C3aMXfaCSb9m70CmEzYh2e69OZl4Tw6v99ixtuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V7VNmiSZ;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 563D9606A32D
	for <git@vger.kernel.org>; Tue,  8 Dec 2026 11:35:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 563D9606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V7VNmiSZ
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bb64c99d2fso39121085e9.3
        for <git@vger.kernel.org>; Tue, 08 Dec 2026 03:35:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796729742; x=1797334542; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ydzVk9Rlt6QQ5hOQ6WVXHNwKvYgWw5Vu6+6ehu/VKOI=;
        b=V7VNmiSZxgDz6Pp3zIQAaSvd961e9Pz7G0mkRpLuC9cdiBwp/dX0iBoxSCK0YSDd9o
         sKd2TpCuaZSIf8df1fFJlYjUmB4ZtiR7h7ANK7dmnBV/0k0+UCessT7FvNJX93h87QyG
         FMa4/R0DMtO7jZCz6R9csM6iwD0BzbDCSrAygwW2IbmRzUY/UkFfPs+9Oi/m0zkg+umI
         77Kxka/oI3PysvIkO52O05Z9cAQTvmBlhNMhhHRv1gYtVSgoxiZoNe0fxKbVJgmio/A5
         KLZ/OKymqYBE8PqewJLm/I3XMKENSAirO50JaPM34Qha78LKaXN0vtsOeUc1CvoKVEGA
         WeRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796729742; x=1797334542;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ydzVk9Rlt6QQ5hOQ6WVXHNwKvYgWw5Vu6+6ehu/VKOI=;
        b=H1ea9BGjQVqo1um66A3b4s41CvgJGxeQ8K+5ZROKdqyOZ0HcqScGNBpHJzuKCm9wpe
         z4g6h16UKJQlPNcuZjF6SdFpsLcb/X2To6eOtxZiFCOdhJooJTb4fy6pkac1l2ztTnvq
         F6q6DX9rO6ZpXBcw9Z2QnzOiSTHrbpYZJDLib+PSVUpwXVzxzIKNw8p/o4HQELdRcYHn
         t9z2F4VRvXlX4maxOTo121Q7IYfJM21kcpQpI7UNOKbLcTBn+17KgP4K7oGvWd2aMxzq
         f8oA/9M1VUR3oj+eNOaR8yZG7iFx0/2w8o5TkGqL5zCSD3xbV/BsNE3yQr5ug9uXn8Qb
         VjmA==
X-Gm-Message-State: APuU4Z/qLtkWOsnU5n3ytVpDVQiwwmVfuPMTAG9M1vLbpL4OnwuRFBhF
	/gwRTT9/MDkMQe/8D63yW4gkwdxPrzY+/hTWJfgKB3xuQvXUrVed52vamZySiQ==
X-Gm-Gg: AZFdTZcHOZbbiAjK6/Nw63XA11AGoqc7Is+EGNxVgAP2YiYK6JxLamt3OtHWiBOxhEn
	otohSvaN0pjB7laRLN4zRDHyW+j3fi4mjlqbwN65MiGjZRARtS/e5X7UV7BdzRoHm7jZF01ZwLC
	u5IkIS57VFImMPmk+0PXL6uPENPdPB67lIBcm02mGV8QKGAjHGCnH1QxqncmDLcAR2cz7HjEllb
	dMhiKZC/PFdX/CU4Bk70wXFpjqFg0eXiQSFKlIFNxM6V4GoRPfIumej98DRUg9SjB6dGM5enoVi
	yJe68zE75U+N6erkZc2PW9aZorSbuTrXcx7ujT06aq5xcaCBCEyP05YKAVhzggMu1qQUcjoS6VW
	U74gx4+eMiQhtC2+UOrO8MybBKWZv+dc9SUV/0eFwX0NWLCGS0T7aWCsdGLRjudHm3a22f7DteD
	GOv51ZzyGCaPnN2EbmwDgSRFPkRfCdxw/jT6dOuIPyzUUdW9eVe8UIq7OO9uxoIXceh2RwEXevq
	dPHXaEJAXmSnBKeQarXijIPdfqf8aVuOBKcwutZ5jZcf0oVeAmTT42x1TbHVfo4PhboNE4ao8+W
	XVmel9+o7kWbAWLRBy50cmA1tbbZISseYoJncBGhedfohCaTDA==
X-Received: by 2002:a05:600c:354f:b0:4ba:73f:ef5 with SMTP id 5b1f17b1804b1-4bbeb8de25dmr280467825e9.34.1796729741379;
        Tue, 08 Dec 2026 03:35:41 -0800 (PST)
Received: from ubuntu26lts1.example.com ([205.147.30.30])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17435e11fsm31721268f8f.51.2026.12.08.03.35.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 03:35:40 -0800 (PST)
From: Elia Pinto <gitter.spiros@gmail.com>
To: git@vger.kernel.org
Cc: Johannes Schindelin <Johannes.Schindelin@gmx.de>,
	Elia Pinto <gitter.spiros@gmail.com>,
	Junio C Hamano <gitster@pobox.com>,
	Toon Claes <toon@iotcl.com>,
	Patrick Steinhardt <ps@pks.im>,
	Jeff King <peff@peff.net>,
	=?UTF-8?q?Ren=C3=A9=20Scharfe?= <l.s.r@web.de>,
	Jonathan Tan <jonathantanmy@fastmail.com>,
	=?UTF-8?q?=C3=86var=20Arnfj=C3=B6r=C3=B0=20Bjarmason?= <avarab@gmail.com>
Subject: [PATCH v4 0/5] loose object size checks and a few size truncations
Date: Tue,  8 Dec 2026 12:35:20 +0100
Message-ID: <cover.1796728916.git.gitter.spiros@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1795069177.git.gitter.spiros@gmail.com>
References: <cover.1795069177.git.gitter.spiros@gmail.com>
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

This round only rewrites the commit messages. The code is the same as
in v3. 2/5 now says why there is no test.

Link to v3:
  https://lore.kernel.org/git/cover.1795069177.git.gitter.spiros@gmail.com/

Elia Pinto (5):
  object-file: check size of inflated loose object against its header
  object-file: use size_t for loose object sizes
  odb/source-loose: check object size when streaming loose objects
  cat-file: use size_t for the length passed to batch_write()
  notes: avoid truncating the size of concatenated notes

 builtin/cat-file.c           |  2 +-
 notes.c                      |  7 +++----
 object-file.c                | 31 +++++++++++++++++++++----------
 object-file.h                |  6 +++---
 odb/source-loose.c           | 19 +++++++++++++++----
 t/lib-loose.sh               |  5 ++++-
 t/t1006-cat-file.sh          | 18 ++++++++++++++++++
 t/t1060-object-corruption.sh | 28 ++++++++++++++++++++++++++++
 8 files changed, 93 insertions(+), 23 deletions(-)

Range-diff against v3:
1:  0d748dbd8e ! 1:  a41dc19a23 object-file: check size of inflated loose object against its header
    @@ Commit message
         object-file: check size of inflated loose object against its header
     
         unpack_loose_rest() allocates a buffer of the size given in the object
    -    header, but never checks that the stream produced that many bytes:
    +    header, but never checks that the stream actually produced that many
    +    bytes.
     
    -     - If the stream is shorter, the unwritten tail of the buffer is handed
    -       out as object content: "git cat-file commit" on an object whose
    -       header says "commit 200" but which holds 44 bytes prints 156 bytes
    -       of uninitialized heap memory.
    +    If the stream is shorter, the rest of the buffer is handed out as
    +    object content. For a commit whose header says 200 bytes but which
    +    holds 44, "git cat-file commit" prints 156 bytes of uninitialized heap
    +    memory.
     
    -     - If the whole object fits into the MAX_HEADER_LEN bytes that
    -       unpack_loose_header() already inflated, the stream has ended before
    -       we get here; we copy only "size" bytes out of that buffer and
    -       silently drop the rest.
    +    If the stream is longer and the whole object already fit into the
    +    MAX_HEADER_LEN bytes inflated by unpack_loose_header(), we copy only
    +    "size" bytes and silently drop the rest.
     
         Compare total_out with the expected size, as unpack_compressed_entry()
    -    and index-pack already do, and say how many bytes we got when they
    -    differ.
    +    and index-pack already do, and report how many bytes we got.
     
    -    Teach loose_obj() in t/lib-loose.sh to write a bogus size, so that the
    +    Teach loose_obj() in t/lib-loose.sh to write a bogus size, so that
         tests can create such objects.
     
         Signed-off-by: Elia Pinto <gitter.spiros@gmail.com>
2:  c9facd8b3b ! 2:  c255540929 object-file: use size_t for loose object sizes
    @@ Commit message
         object-file: use size_t for loose object sizes
     
         Since c6a4629e32 (odb: use size_t for object_info.sizep and the size
    -    APIs, 2026-06-15), parse_loose_header() reports the object size as a
    -    size_t, but unpack_loose_rest() takes it as an "unsigned long". Where
    -    "long" has 32 bits while size_t has 64, as on 64-bit Windows, a header
    -    claiming 4GiB + 5 bytes makes us allocate 6 bytes; the check added by
    -    the previous commit passes, as the stream does hold 5 bytes, and the
    -    caller then reads the object as 4GiB + 5 bytes long.
    +    APIs, 2026-06-15), parse_loose_header() returns the object size as a
    +    size_t, but unpack_loose_rest() takes an "unsigned long". On 64-bit
    +    Windows, where "long" is 32 bits and size_t is 64, a header claiming
    +    4GiB + 5 bytes makes us allocate only 6 bytes. The check from the
    +    previous commit passes, since the stream does hold 5 bytes, and the
    +    caller then treats the object as 4GiB + 5 bytes long.
     
    -    Use size_t along the whole loose object reading path. No st_add() is
    -    needed on the way: the size is parsed with st_mult() and st_add(), and
    -    a buffer of that size is allocated with xmallocz() before anything is
    -    added to it or subtracted from it.
    +    Use size_t along the whole reading path. The size is parsed with
    +    st_mult() and st_add() and allocated with xmallocz() before any
    +    arithmetic on it, so no other overflow checks are needed.
     
    -    No test, as the reader allocates the claimed size before it notices
    -    the short stream. On Windows,
    -
    -            printf short |
    -            loose_obj .git/objects commit $((4 * 1024 * 1024 * 1024 + 5))
    -
    -    and "git cat-file commit" on the resulting object reproduce it.
    +    There is no test. On Linux and macOS it would pass even without this
    +    patch, and with the patch the reader allocates the full 4GiB + 5 bytes
    +    from the header before it notices the short stream, so a test would
    +    need more than 4GiB of memory.
     
         Signed-off-by: Elia Pinto <gitter.spiros@gmail.com>
     
3:  c694d3e128 ! 3:  0170619868 odb/source-loose: check object size when streaming loose objects
    @@ Metadata
      ## Commit message ##
         odb/source-loose: check object size when streaming loose objects
     
    -    read_istream_loose() streams a loose object until zlib reports the end
    -    of the stream, but never compares the number of bytes with the size in
    -    the object header. "git cat-file blob" on an object whose stream is
    -    shorter or longer than its header claims thus exits with 0, writing a
    +    read_istream_loose() streams a loose object until zlib reports the end,
    +    without comparing the number of bytes with the size in the header. So
    +    "git cat-file blob" on a corrupt object exits with 0, while writing a
         different number of bytes than "git cat-file -s" reports.
     
    -    Count the bytes handed out and fail the read if they do not match once
    -    the stream ends. Like the other errors in this function, this returns
    -    -1 silently and leaves the message to the caller, e.g. "unable to
    -    stream <oid> to stdout" from cat-file.
    +    Count the bytes and fail the read if they don't match at the end of
    +    the stream. As with the other errors in this function, return -1 and
    +    let the caller report it, e.g. "unable to stream <oid> to stdout" in
    +    cat-file.
     
         Signed-off-by: Elia Pinto <gitter.spiros@gmail.com>
     
4:  99bf45c606 ! 4:  f29bc0282f cat-file: use size_t for the length passed to batch_write()
    @@ Metadata
      ## Commit message ##
         cat-file: use size_t for the length passed to batch_write()
     
    -    batch_write() takes the length of the data as an "int", but its callers
    -    pass the size of whole objects, a size_t. On all platforms, an object
    -    between 2GiB and 4GiB gets a negative length, which fwrite() and
    -    write_or_die() see as an enormous size_t: "git cat-file --batch" writes
    -    memory past the end of the object to stdout until it dies with "write
    -    error: Bad address". Larger objects are truncated instead. Blobs are
    -    affected only with --filters or --textconv, as they are otherwise
    -    streamed.
    +    batch_write() takes the length as an "int", but its callers pass the
    +    size of whole objects. On every platform, an object between 2GiB and
    +    4GiB gets a negative length, which fwrite() and write_or_die() take as
    +    a huge size_t. "git cat-file --batch" then dumps memory past the end of
    +    the object until it dies with "write error: Bad address". Larger
    +    objects get truncated. Blobs are only affected with --filters or
    +    --textconv, since they are otherwise streamed.
     
         Both callees take a size_t, so just change the parameter type.
     
5:  d0cc63a8ed ! 5:  8f64f5e521 notes: avoid truncating the size of concatenated notes
    @@ Metadata
      ## Commit message ##
         notes: avoid truncating the size of concatenated notes
     
    -    combine_notes_concatenate() reads both notes with odb_read_object(),
    -    which returns their sizes as size_t, but computes the size of the
    -    combined buffer in an "unsigned long". On 64-bit Windows, where "long"
    -    has 32 bits while size_t has 64, two notes adding up to 4GiB or more
    -    give a small buf_len: we allocate that many bytes and then memcpy()
    -    the full contents of both notes into the buffer, writing far past its
    -    end.
    +    combine_notes_concatenate() gets the sizes of both notes as size_t, but
    +    adds them up in an "unsigned long". On 64-bit Windows, two notes
    +    totalling 4GiB or more give a small buf_len, and copying both notes
    +    into the buffer then writes far past its end.
     
    -    The notes can come from a fetched notes ref. Besides notes merges with
    -    the "union" strategy and notes.rewriteMode=concatenate (the default),
    -    the function is also used when loading a notes tree that contains more
    -    than one note for the same object, e.g. at different fanout levels, so
    -    merely displaying such notes is enough to trigger it.
    +    Besides "union" notes merges and notes.rewriteMode=concatenate (the
    +    default), the function also runs when a notes tree has more than one
    +    note for the same object, e.g. at different fanout levels. The notes
    +    may come from a fetched notes ref, so merely displaying them is
    +    enough.
     
    -    Compute the size as a size_t with st_add3(), and go through
    -    cast_size_t_to_ulong() when passing it to odb_write_object(), whose
    -    length parameter is still an "unsigned long". That makes us die on such
    -    platforms instead of writing a truncated blob, until the write API
    -    learns about size_t, too.
    +    Compute the size with st_add3(). odb_write_object() still takes an
    +    "unsigned long", so pass the size through cast_size_t_to_ulong().
    +    That way we die on such platforms instead of writing a truncated blob.
     
    -    No test, as triggering this needs a platform with a 32-bit "long" and
    -    notes larger than 4GiB.
    +    No test, as this needs a 32-bit "long" and notes over 4GiB.
     
         Signed-off-by: Elia Pinto <gitter.spiros@gmail.com>
     

base-commit: d33fd98df5ded28b9e01411e3a272517291825da
-- 
2.53.0

