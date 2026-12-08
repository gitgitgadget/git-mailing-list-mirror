Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796723922;
	b=Tkzo5eTw6tOFpgK1rwkS7p7FjdLaHyyzezxZiiLSBLn9uPo4lJo9+TKKr0aLJcDbYpMk
	 4e4e1LXGEy6CUHWLbROVL/dFs9OXIg4cXCu5xNPc3B7P/Ery7hz8EorRVOP9fuIqZbKHX
	 Hq0COiB19ETyF1C/0dhfp4DOmXbQRwR0L0m4ipOFoSJgUjDDJ2n0W4ae2Ti0wqRsDunwJ
	 6G7EmggWvgU7pvDwT3Muj6QPwNUiAk/x49QU9TkoNzYnaFzCTE49SglXULvP5RTNImA2F
	 jBXFLZJCTMOQi8eKnCE8umK7xIrcIYJBLy5DxrZZzbtWFXDiopaBEKBNWOPF99bXg0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796723922;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=cdDmV7GMqgefbsvYamYeMbhGiaTv5Tr5CoE34TTXkOw=;
	b=SqtVrOqiy7HPyFsknhme7Eu5azsGwLaeO6X4dzQO+IIVz1bj7l11g746iTtTPp1LeYsa
	 01TsjqfhBFCco9GFcjE3/frtA7Q/msX6aqoAX2D9eTj3VOkbk7P3QoYu8/o1Zsr493+jq
	 RRyly608aYNYYtKWIpj4qWQ7tNTTARr85t0HDePEpZCQHbo7rOqaX0UUXWBD4iCmY64LN
	 W6vVVCLXq1H4CmYgjDj/TjjBbA2WfWbMmvP+tjDifFERvhP7n+yq6JJUWoPbJ/OBcwudn
	 Eo2EaOt3waYHIzoBm/Fjd/P6OfA5ujQunBDk0y36mZpCSuZYWGs0iVOf9mmOsxyexCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KvrYX68I;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B81F2606A31D
	for <git@vger.kernel.org>; Tue,  8 Dec 2026 09:58:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B81F2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KvrYX68I
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4c3f0acc1easo557749f8f.0
        for <git@vger.kernel.org>; Tue, 08 Dec 2026 01:58:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796723920; x=1797328720; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cdDmV7GMqgefbsvYamYeMbhGiaTv5Tr5CoE34TTXkOw=;
        b=KvrYX68IEOco1Ant7gkH7k2M2YS+bIIFUZ+i5esazXMdcYUtuP1oVBHjtyt4WhNiI8
         GGZ0peMTn8JIT1EmimHgUOKb8IV9VjZUoYOIVjVxl6adPhThmodklM5WVUFFBLGB+0HW
         WNHnAVNlJzP4WF3Y8suJdlOWDzFvPeDMFlpDJKWb2Xm5GCDfpy0kpFgOqRum+QKmEBNo
         D25O/7aoiW5+rNrzRlITnVbzodQd0oJZmrc2UNujcW83P4KlkIB5LCr36pSL+C2x9bKs
         DZdNzGpea8mqgNs94Uj82yzh/jAhcmZvSSuBtVlowYMwujZ6TEuy+QRX2l7rzib+2FNE
         hlXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796723920; x=1797328720;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cdDmV7GMqgefbsvYamYeMbhGiaTv5Tr5CoE34TTXkOw=;
        b=kkgAQ+gq7WldMMxJPd6F+1zeiy9gfA1kmH7lsMezIV0kdz4VUr3hFUHYrBgZdWXPCv
         EENA2nfZDShmOhO+hZhn1HzV1+7yiTJcRHhc28fHruz5ofJDnI9K5xbXD2o+OMsDDF+K
         2jhGPm9fpdpgPKWfV3YydrOOxbKPxP8pclXBGR0VeDohpjlxo1pck3K0wfTfJ+KWN/si
         nKu7tZES1wprJTgp6iLQ/o6UG8SamIMgMNqmJxJG3IIcaADuq4S/xd792lqp1bn6NbzJ
         d2raJTH/YVCjGrzLOIzUUslx1XKR1HwK1lEVCWi6ZWPiyGznuTKRb7mt4ELv3g1KUoXE
         URmQ==
X-Gm-Message-State: AB4q+uEEhLyZP4WO24uP9f1mbynAWIJWsL1x3MMyxJqJrZ4f1Bs1XT6S
	eHXvbXk0iTms1sIzc+dxqphm2lffZ/PjXOJCaCM3qh8Q8fh8w0lzve29HKYIsA==
X-Gm-Gg: AZFdTZfRQBiZheu5USEpk5sokr+XN/I5yyi9HHaSK4DU0SFq/C/kwr5OLvLKoI0RiCv
	0sc8RPGVTt+zF9r3Xhtj+bekV3Elz7Tpskb+1d3H4rS3/UzvAy6rPfGw9uoeIWbh3FH7VeYCczp
	VN9dVQheV4z6iIiJgFSeLxkoLCCSRvAo4pvXX6zqBvF0zfmGMhxdrIMeoXhR5Gk4D5FUWn1JVyS
	hXp8rZz2FaOgC8PvvoaLLH1ZnifNbuu9FRTzIr9PlkiHyEbcY4DXM0QzvqvOL55hWg3JWOfPLo9
	aHAnXyjheWgcSobxQxT7yd5oKuUSn0tcU2wUUBT3ko2cZeRkrLCFiqflXE1Og4o8jgODR02UByL
	Hv68grHjeNqt0xSYc34GYtgRAOsmK+Esd0Xyt/ClfhvIRVD7ezdFJ9iy01zt84FHJf2ucFuEWbh
	c/3UyVlOzq9UDgrRUNvUOxsO09Ql/mHq19a/78n1UMh94+W4F2GzmZrwERaiZJN4IG0/QwwWKq4
	w/rQNd6mPIWi1nDTQ2MSmvEDYGiE/knxlVtMDmfh/rbIWrc31m6wbgEEwwPTQ0BFmDaPm+Z2IE7
	q8PpRTeZHihDMNKEtCQkucM1bAqgnA+OPqNOl3rtn6me+6dbKA==
X-Received: by 2002:a05:6000:4615:b0:491:c392:1f31 with SMTP id ffacd0b85a97d-4dd83ddbaa6mr4660594f8f.28.1796723919867;
        Tue, 08 Dec 2026 01:58:39 -0800 (PST)
Received: from ubuntu26lts1.example.com ([205.147.30.30])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1738cfa05sm30927630f8f.35.2026.12.08.01.58.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 01:58:39 -0800 (PST)
From: Elia Pinto <gitter.spiros@gmail.com>
To: git@vger.kernel.org
Cc: Patrick Steinhardt <ps@pks.im>,
	Johannes Schindelin <Johannes.Schindelin@gmx.de>,
	Jeff King <peff@peff.net>,
	Junio C Hamano <gitster@pobox.com>,
	Christian Couder <christian.couder@gmail.com>,
	Phillip Wood <phillip.wood123@gmail.com>,
	Toon Claes <toon@iotcl.com>,
	Elia Pinto <gitter.spiros@gmail.com>,
	Shuqi Liang <cheskaqiqi@gmail.com>,
	Karthik Nayak <karthik.188@gmail.com>,
	=?UTF-8?q?=C3=86var=20Arnfj=C3=B6r=C3=B0=20Bjarmason?= <avarab@gmail.com>
Subject: [PATCH v4 0/4] use size_t for a few more object and buffer sizes
Date: Tue,  8 Dec 2026 10:58:24 +0100
Message-ID: <cover.1796723455.git.gitter.spiros@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1793439137.git.gitter.spiros@gmail.com>
References: <cover.1793439137.git.gitter.spiros@gmail.com>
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

Thanks to Christian Couder, Phillip Wood and Toon Claes for reviewing
v3.

This round only rewords the commit messages; the code is unchanged.

Changes since v3:

 - 1/4: say that size_t is 64 bits on Windows, and shorten the
   paragraph about the test.
 - 2/4: replace the paragraph about what would happen if
   MAX_XDIFF_SIZE went away with the actual reason for changing
   diff_words_append() (Christian).
 - 3/4: the "git add" failure is about "text" files (Christian, Toon).
 - 4/4: make clear that the counters overflow on the common 64-bit
   platforms, not only on Windows, and say what "check the size hint"
   meant.

Christian's series "Allow merges with results over 2 GiB on 64-bit
Windows" makes the same change as 1/4 in its 2/3; Christian said he
would rebase it on top of this series and drop that patch.

Christian also suggested EXPENSIVE tests for 3/4 and 4/4. I haven't
added them: each would need yet another file over 4GiB, and 1/4
already has one. I can add them if they are wanted. The cleanup of the
existing t1007 tests he suggested will come as a separate series.

Link to v3:
  https://lore.kernel.org/git/cover.1793439137.git.gitter.spiros@gmail.com/

Elia Pinto (4):
  odb: use size_t for the length of objects to write
  diff: use size_t for the allocation size of word-diff buffers
  convert: use size_t for buffer sizes
  convert: use size_t for text statistics and ident counts

 attr.c                 |  2 +-
 convert.c              | 24 ++++++++++++------------
 diff.c                 |  4 ++--
 odb.c                  |  2 +-
 odb.h                  |  4 ++--
 odb/source-inmemory.c  |  2 +-
 odb/source-loose.c     |  2 +-
 odb/source.h           |  2 +-
 read-cache-ll.h        |  2 +-
 read-cache.c           |  4 ++--
 t/t1007-hash-object.sh | 11 +++++++++++
 11 files changed, 35 insertions(+), 24 deletions(-)

Range-diff against v3:
1:  4961a1824a ! 1:  1a0fe5efdc odb: use size_t for the length of objects to write
    @@ Commit message
     
         c6a4629e32 (odb: use size_t for object_info.sizep and the size APIs,
         2026-06-15) widened the read side of the object database API, and the
    -    write_object() callback of odb_source already takes a size_t. But
    -    odb_write_object_ext(), odb_write_object() and odb_source_write_object()
    -    in front of it, as well as write_loose_object() behind it, still take
    -    an "unsigned long", which is only 32 bits wide on Windows.
    +    write_object() callback of odb_source already takes a size_t. But the
    +    functions around it, odb_write_object_ext(), odb_write_object(),
    +    odb_source_write_object() and write_loose_object(), still take an
    +    "unsigned long", which on Windows is 32 bits while size_t is 64.
     
    -    Most callers hand them a size_t from a strbuf or from odb_read_object(),
    -    which silently gets truncated. The most visible case is index_mem() and
    -    index_stream_convert_blob(): when "git add" or "git hash-object -w"
    -    runs a file over 4GiB through a conversion (core.autocrlf, which is on
    -    by default in Git for Windows, an eol or ident attribute, or a clean
    -    filter), we write a blob made of the first "size mod 2^32" bytes. The
    -    index records it with the stat data of the real file, so "git status"
    -    stays clean and nobody notices until the file is checked out again.
    -    "git hash-object" without "-w" uses hash_object_file(), which takes a
    -    size_t, so the two disagree on the object ID of the same file.
    +    Most callers hand them a size_t from a strbuf or from
    +    odb_read_object(), and the length is silently truncated. This shows up
    +    when "git add" or "git hash-object -w" runs a file over 4GiB through a
    +    conversion (core.autocrlf, on by default in Git for Windows, an eol or
    +    ident attribute, or a clean filter): index_mem() and
    +    index_stream_convert_blob() write a blob holding only the first "size
    +    mod 2^32" bytes. The index records it with the stat data of the real
    +    file, so "git status" stays clean and nobody notices until the file is
    +    checked out again. "git hash-object" without "-w" goes through
    +    hash_object_file(), which takes a size_t, so it reports a different
    +    object ID for the same file.
     
         Use size_t throughout, including for the size kept by the in-memory
         source.
     
    -    The existing "hash filtered files over 4GB correctly" test in t1007
    -    only hashes, so add a variant that writes the object with "git
    -    hash-object -w" and checks its object ID and that it exists. Like the
    -    other tests over 4GB, it needs EXPENSIVE and SIZE_T_IS_64BIT. Truncating
    -    the length to 32 bits in odb_write_object_ext(), as happens on Windows
    -    without this patch, makes it fail with a different object ID.
    +    The existing t1007 test for filtered files over 4GB only hashes them;
    +    add one that writes the object with "-w" and checks its object ID and
    +    that it exists.
     
         Signed-off-by: Elia Pinto <gitter.spiros@gmail.com>
     
2:  b27ef2a888 ! 2:  7314b20a22 diff: use size_t for the allocation size of word-diff buffers
    @@ Commit message
         Since 3c7a31204f (xdiff: use size_t for buffer sizes, 2026-09-30) the
         size of an mmfile_t is a size_t, but the word-diff code still grows
         these buffers with ALLOC_GROW() using an "unsigned long" (in struct
    -    diff_words_buffer) or a "long" (in diff_words_fill()) for the allocated
    -    size.
    +    diff_words_buffer) or a "long" (in diff_words_fill()) for the
    +    allocated size.
     
    -    On platforms where "long" is 32 bits wide this is not just cosmetic.
    -    diff_words_fill() writes every word followed by a newline, so its
    -    output can be up to twice as large as its input, which is limited by
    -    MAX_XDIFF_SIZE to just under 1GiB. alloc_nr() computes (alloc + 16) * 3
    -    in the type of "alloc", which overflows a signed 32-bit "long" as soon
    -    as the buffer grows past about 700MiB. The result is undefined behavior,
    -    in practice a negative size that REALLOC_ARRAY() turns into a huge
    -    allocation request and a die().
    +    Where "long" is 32 bits wide while size_t is wider, this is a real
    +    problem in diff_words_fill(). It writes every word followed by a
    +    newline, so its output can be about twice as large as its input, which
    +    MAX_XDIFF_SIZE limits to just under 1GiB. alloc_nr() computes
    +    (alloc + 16) * 3 / 2 in the type of "alloc", so a signed 32-bit "long"
    +    overflows once the buffer grows past about 680MiB. That is undefined
    +    behavior, and in practice a negative size that REALLOC_ARRAY() turns
    +    into a huge allocation request and a die().
     
    -    The buffer in diff_words_append() is bounded by MAX_XDIFF_SIZE, so
    -    there it is only a matter of consistency, but if that limit ever went
    -    away, ALLOC_GROW() would truncate the requested size, and the memcpy()
    -    right after it would overflow the buffer.
    +    In diff_words_append() nothing overflows, but "alloc" there tracks the
    +    allocation behind "text", so it should have the same type as
    +    text.size.
     
         Use size_t for both.
     
    +    Helped-by: Christian Couder <christian.couder@gmail.com>
         Signed-off-by: Elia Pinto <gitter.spiros@gmail.com>
     
      ## diff.c ##
3:  1617177880 ! 3:  efadb06246 convert: use size_t for buffer sizes
    @@ Commit message
     
         The conversion code receives its buffers with a size_t length, but the
         helpers that scan them, gather_stats(), gather_convert_stats(),
    -    gather_convert_stats_ascii() and count_ident(), take an "unsigned long".
    -    On platforms where that is 32 bits wide, like Windows, they only look
    -    at the first "size mod 2^32" bytes of a file over 4GiB. The decision
    -    whether a file is binary, or contains CRLF line endings or "$Id$"
    -    keywords, is then based on that prefix, and we may convert the line
    -    endings of a file that is binary further down, or not expand keywords
    -    that appear after the first 4GiB.
    +    gather_convert_stats_ascii() and count_ident(), take an "unsigned
    +    long". On platforms where that is 32 bits while size_t is 64, like
    +    Windows, they only see the first "size mod 2^32" bytes of a file over
    +    4GiB. Whether the file is binary, has CRLF line endings or contains
    +    "$Id$" is then decided on that prefix alone, so we may convert the
    +    line endings of a file that turns out to be binary further down, or
    +    leave keywords after the first 4GiB unexpanded.
     
         read_blob_data_from_index(), which feeds has_crlf_in_index(),
    -    get_cached_convert_stats_ascii() and the reading of .gitattributes from
    -    the index, gets the size of the blob as a size_t, but hands it out
    -    through cast_size_t_to_ulong(), so on such platforms "git add" of a file
    -    whose staged version is over 4GiB dies when core.autocrlf is in effect.
    +    get_cached_convert_stats_ascii() and the reading of .gitattributes
    +    from the index, gets the size of the blob as a size_t but hands it out
    +    through cast_size_t_to_ulong(). On those platforms, "git add" of a
    +    "text" file whose staged version is over 4GiB dies when core.autocrlf
    +    is in effect.
     
         Use size_t for all of them.
     
4:  153463b531 ! 4:  6db46b3f11 convert: use size_t for text statistics and ident counts
    @@ Metadata
      ## Commit message ##
         convert: use size_t for text statistics and ident counts
     
    -    gather_stats() and count_ident() use "unsigned" and "int" counters to
    -    count characters and markers in buffers whose sizes are measured in
    -    size_t. On platforms where size_t can exceed 32 bits, large inputs can
    -    overflow these counters.
    +    gather_stats() counts characters in "unsigned" fields of struct
    +    text_stat, and count_ident() counts "$Id$" markers in an "int". These
    +    are 32 bits wide on the common 64-bit platforms, Linux and macOS
    +    included, while the buffers they scan are measured in a 64-bit size_t,
    +    so a large enough input overflows them. A file with exactly 2^32 lone
    +    LFs, for example, wraps lonelf back to zero, and
    +    will_convert_lf_to_crlf() then decides there is nothing to convert.
     
    -    For example, a file with exactly 2^32 lone LFs wraps lonelf back
    -    to zero, causing will_convert_lf_to_crlf() to miss the conversion.
    +    Use size_t for the counters, which cannot overflow when they count the
    +    bytes of a buffer held in memory. In ident_to_worktree(), compute the
    +    size hint passed to strbuf_grow() with st_add() and st_mult(), so that
    +    it dies instead of wrapping around.
     
    -    Switch the counters to size_t and check the size hint for overflow.
    -
    -    Triggering this requires processing over 4GiB of input, so no test
    -    is added.
    +    Triggering this requires more than 4GiB of input, so no test is added.
     
         Suggested-by: Patrick Steinhardt <ps@pks.im>
         Signed-off-by: Elia Pinto <gitter.spiros@gmail.com>

base-commit: d33fd98df5ded28b9e01411e3a272517291825da
-- 
2.53.0

